mixin TransformMapper<Entity, Domain> {
  Domain toDomain(Entity entity);
  Entity toEntity(Domain domain);
  List<Domain> toDomainList(List<Entity> entities);
  List<Entity> toEntityList(List<Domain> domains);
}
