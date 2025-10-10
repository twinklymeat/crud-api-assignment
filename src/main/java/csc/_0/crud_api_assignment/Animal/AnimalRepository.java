package csc._0.crud_api_assignment.Animal;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

@Repository
public interface AnimalRepository extends JpaRepository<Animal, Long> {

    List<Animal> getBirdsByColor(String color);

    @Query(value = "select * from animals s where s.wingspan >= ?1", nativeQuery = true)
    List<Animal> getBirdsByWingspan(double wingspan);

    @Query(value = "select * from animals s where s.name like %?1% ", nativeQuery = true)
    List<Animal> getBirdsByName(String name);
}
