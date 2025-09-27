// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputComponent.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"


void APlayerInputComponent::BeginPlay()
{
	Super::BeginPlay();
	
	// Get the Enhanced Input Subsystem
	if (APlayerController* PlayerController = Cast<APlayerController>(GetController()))
	{
		if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(PlayerController->GetLocalPlayer()))
		{
			// Add the mapping context so we get controls
			Subsystem->AddMappingContext(DefaultMappingContext, 0);
		}
	}
}


void APlayerInputComponent::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	// Cast the Input Component to the Enhanced Input Component
	UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(PlayerInputComponent);

	if (EnhancedInputComponent)
	{
		// Bind the actions
		EnhancedInputComponent->BindAction(MoveAction, ETriggerEvent::Triggered, this, &APlayerInputComponent::Move);
		EnhancedInputComponent->BindAction(LookAction, ETriggerEvent::Triggered, this, &APlayerInputComponent::Look);
	}
}

void APlayerInputComponent::Move(const FInputActionValue& Value)
{
	// Input is a Vector2D
	FVector2D MovementVector = Value.Get<FVector2D>();

	// Add movement to the character
	if (APawn* ControlledPawn = GetPawn())
	{
		ControlledPawn->AddMovementInput(GetActorForwardVector(), MovementVector.Y);
		ControlledPawn->AddMovementInput(GetActorRightVector(), MovementVector.X);
	}
}

void APlayerInputComponent::Look(const FInputActionValue& Value)
{
	// Input is a Vector2D
	FVector2D LookAxisVector = Value.Get<FVector2D>();
	
	if (APawn* ControlledPawn = GetPawn())
	{
		ControlledPawn->AddControllerYawInput(LookAxisVector.X);
		ControlledPawn->AddControllerPitchInput(LookAxisVector.Y);
	}
}