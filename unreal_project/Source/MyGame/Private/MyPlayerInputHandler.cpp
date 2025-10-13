#include "PlayerInputComponent.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerController.h"
#include "Engine/World.h"

// Sets default values for this component's properties
UPlayerInputComponent::UPlayerInputComponent()
{
	// Set this component to be initialized when the game starts, and to be ticked every frame.  You can turn these features
	// off to improve performance if you don't need them.
	PrimaryComponentTick.bCanEverTick = true;
}


// Called when the game starts
void UPlayerInputComponent::BeginPlay()
{
	Super::BeginPlay();

	// ...
}


// Called every frame
void UPlayerInputComponent::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);

	// ...
}

void UPlayerInputComponent::MoveForward(float Value)
{
	if (ACharacter* Character = Cast<ACharacter>(GetOwner()))
	{
		Character->AddMovementInput(Character->GetActorForwardVector(), Value);
	}
}

void UPlayerInputComponent::MoveRight(float Value)
{
	if (ACharacter* Character = Cast<ACharacter>(GetOwner()))
	{
		Character->AddMovementInput(Character->GetActorRightVector(), Value);
	}
}

void UPlayerInputComponent::LookUp(float Value)
{
	if (APlayerController* PC = Cast<APlayerController>(GetOwner()))
	{
		PC->AddPitchInput(Value);
	}
}

void UPlayerInputComponent::Turn(float Value)
{
	if (APlayerController* PC = Cast<APlayerController>(GetOwner()))
	{
		PC->AddYawInput(Value);
	}
}

void UPlayerInputComponent::SetupPlayerInput(UInputComponent* PlayerInputComponent)
{
	// Example binding for WASD keys
	PlayerInputComponent->BindAxis("MoveForward", this, &UPlayerInputComponent::MoveForward);
	PlayerInputComponent->BindAxis("MoveRight", this, &UPlayerInputComponent::MoveRight);
	PlayerInputComponent->BindAxis("LookUp", this, &UPlayerInputComponent::LookUp);
	PlayerInputComponent->BindAxis("Turn", this, &UPlayerInputComponent::Turn);
}