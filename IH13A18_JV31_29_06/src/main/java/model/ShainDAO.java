package model;

import java.util.ArrayList;
import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.persistence.criteria.CriteriaBuilder;
import javax.persistence.criteria.CriteriaQuery;
import javax.persistence.criteria.Predicate;
import javax.persistence.criteria.Root;


/**
 * DAO(Data Access Object):データベースへのアクセスを行うクラスを作り、そのクラスを通してデータベースへアクセスするデザインパターン
 * 
 */
public class ShainDAO {

    private EntityManagerFactory emf = Persistence.createEntityManagerFactory("IH13A18_JV31_29_06_PU");

    /**
     * 全件検索
     * @return 社員データ
     */
    public List<Shain> findAll() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("SELECT s FROM Shain s", Shain.class).getResultList();
            //絞り込み条件を付けたい場合
            //return em.createQuery("SELECT s FROM Shain s", Shain.class).setParameter("pattern", "高%").getResultList();
        } finally {
            em.close();
        }
    }
    
    public List<Shain> search(String name, String gender, String note, String sortField, boolean asc) {
    	EntityManager em = emf.createEntityManager();
    	try {
			
			CriteriaBuilder cb = em.getCriteriaBuilder();
			
			
			CriteriaQuery<Shain> cq = cb.createQuery(Shain.class);
			
			
			Root<Shain> root = cq.from(Shain.class);
			
			
			List<Predicate> predicates = new ArrayList<>();
			
			if (name != null && !name.isEmpty()) {
				predicates.add(cb.like(root.get("name"),"%" + name + "%"));
			}
			if (gender != null && !gender.isEmpty()) {
				predicates.add(cb.equal(root.get("gender"),gender));
			}
			if (note !=null && !note.isEmpty()) {
				predicates.add(cb.like(root.get("note"), "%" + note + "%" ));
			}
			cq.select(root).where(predicates.toArray(new Predicate[0]));
			
			// 並び替え
			if (sortField != null && !sortField.isEmpty()) {
			    if ("gender".equals(sortField)) {
			        
			        javax.persistence.criteria.Expression<Integer> genderOrder =
			            cb.<Integer>selectCase()
			              .when(cb.equal(root.get("gender"), "M"), 1)
			              .when(cb.equal(root.get("gender"), "F"), 2)
			              .when(cb.equal(root.get("gender"), "O"), 3)
			              .otherwise(4);

			        if (asc) {
			            cq.orderBy(cb.asc(genderOrder));
			        } else {
			            cq.orderBy(cb.desc(genderOrder));
			        }
			    } else {
			        
			        if (asc) {
			            cq.orderBy(cb.asc(root.get(sortField)));
			        } else {
			            cq.orderBy(cb.desc(root.get(sortField)));
			        }
			    }
			}
			
			// 実行して結果をリターン
			return em.createQuery(cq).getResultList();

    	}finally {
			em.close();
		}
	}
    
    public void save(Shain shain) {
        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(shain);
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }

    public Shain findById(int id) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.find(Shain.class, id);
        } finally {
            em.close();
        }
    }

    public void update(Shain shain) {
        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(shain);
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }

    public void delete(int id) {
        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();
            Shain s = em.find(Shain.class, id);
            if (s != null) {
                em.remove(s);
            }
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }

    
}
