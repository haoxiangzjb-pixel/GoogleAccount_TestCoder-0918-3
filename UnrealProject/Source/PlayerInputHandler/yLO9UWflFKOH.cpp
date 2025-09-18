// yLO9UWflFKOH.cpp
// Player Input Handler for Unreal Engine
// This class handles player input for movement and actions

#include "CoreMinimal.h"
#include "GameFramework/Pawn.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Character.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Components/InputComponent.h"
#include "yLO9UWflFKOH.h" // Header file for this class

// Sets default values
AyLO9UWflFKOH::AyLO9UWflFKOH()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;

}

// Called when the game starts or when spawned
void AyLO9UWflFKOH::BeginPlay()
{
	Super::BeginPlay();
	
}

// Called every frame
void AyLO9UWflFKOH::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Called to bind functionality to input
void AyLO9UWflFKOH::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);

	// Binding movement inputs
	PlayerInputComponent->BindAxis(TEXT("MoveForward"), this, &AyLO9UWflFKOH::MoveForward);
	PlayerInputComponent->BindAxis(TEXT("MoveRight"), this, &AyLO9UWflFKOH::MoveRight);
	
	// Binding look inputs
	PlayerInputComponent->BindAxis(TEXT("Turn"), this, &AyLO9UWflFKOH::Turn);
	PlayerInputComponent->BindAxis(TEXT("LookUp"), this, &AyLO9UWflFKOH::LookUp);
	
	// Binding action inputs
	PlayerInputComponent->BindAction(TEXT("Jump"), IE_Pressed, this, &ACharacter::Jump);
	PlayerInputComponent->BindAction(TEXT("Jump"), IE_Released, this, &ACharacter::StopJumping);
}

void AyLO9UWflFKOH::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void AyLO9UWflFKOH::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
	}
}

void AyLO9UWflFKOH::Turn(float Rate)
{
	// Calculate delta for this frame from the rate information
	AddControllerYawInput(Rate * BaseTurnRate * GetWorld()->GetDeltaSeconds());
}

void AyLO9UWflFKOH::LookUp(float Rate)
{
	// Calculate delta for this frame from the rate information
	AddControllerPitchInput(Rate * BaseLookUpRate * GetWorld()->GetDeltaSeconds());
}