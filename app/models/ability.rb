class Ability
  include CanCan::Ability

  def initialize(user, request=nil)
    can :manage, :all
  end
end
