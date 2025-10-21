#include "PlayerInputHandler_12345.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerController.h"
#include "Components/InputComponent.h"
#include "Engine/Engine.h"

// Sets default values
APlayerInputHandler_12345::APlayerInputHandler_12345()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler_12345::BeginPlay()
{
	Super::BeginPlay();
	
}

// Called every frame
void APlayerInputHandler_12345::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Called to bind functionality to input
void APlayerInputHandler_12345::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);
	
	// Bind movement events
	PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputHandler_12345::MoveForward);
	PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputHandler_12345::MoveRight);

	// Bind action events
	PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &ACharacter::Jump);
	PlayerInputComponent->BindAction("Jump", IE_Released, this, &ACharacter::StopJumping);
}

void APlayerInputHandler_12345::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Add forward movement
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void APlayerInputHandler_12345::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Add right movement
		AddMovementInput(GetActorRightVector(), Value);
	}
}