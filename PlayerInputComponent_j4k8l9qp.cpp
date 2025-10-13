// Copyright Epic Games, Inc. All Rights Reserved.

#include "PlayerInputComponent.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"

UPlayerInputComponent::UPlayerInputComponent(const FObjectInitializer& ObjectInitializer)
	: Super(ObjectInitializer)
{
}

void UPlayerInputComponent::BeginPlay()
{
	Super::BeginPlay();

	// Get the Enhanced Input subsystem
	if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(GetLocalPlayer()))
	{
		// Add the mapping context so we get controls
		Subsystem->AddMappingContext(InputMappingContext, 0);
	}
}

void UPlayerInputComponent::SetupInputComponent()
{
	// Call the parent implementation
	Super::SetupInputComponent();

	// Get the Enhanced Input component
	UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent);

	if (EnhancedInputComponent)
	{
		// Binding actions
		EnhancedInputComponent->BindAction(MoveAction, ETriggerEvent::Triggered, this, &UPlayerInputComponent::Move);
		EnhancedInputComponent->BindAction(LookAction, ETriggerEvent::Triggered, this, &UPlayerInputComponent::Look);
		EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &UPlayerInputComponent::Jump);
		EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Completed, this, &UPlayerInputComponent::StopJump);
	}
}

void UPlayerInputComponent::Move(const FInputActionValue& Value)
{
	// Get the movement vector from the input
	FVector2D MovementVector = Value.Get<FVector2D>();

	// Add movement to the owning character
	if (APawn* const Pawn = GetPawn())
	{
		if (USceneComponent* const PawnRoot = Pawn->GetRootComponent())
		{
			Pawn->AddMovementInput(PawnRoot->GetRightVector(), MovementVector.X);
			Pawn->AddMovementInput(PawnRoot->GetForwardVector(), MovementVector.Y);
		}
	}
}

void UPlayerInputComponent::Look(const FInputActionValue& Value)
{
	// Get the look vector from the input
	FVector2D LookVector = Value.Get<FVector2D>();

	if (APawn* const Pawn = GetPawn())
	{
		Pawn->AddControllerYawInput(LookVector.X);
		Pawn->AddControllerPitchInput(LookVector.Y);
	}
}

void UPlayerInputComponent::Jump()
{
	// Handle jump start
	if (ACharacter* const Character = Cast<ACharacter>(GetPawn()))
	{
		Character->Jump();
	}
}

void UPlayerInputComponent::StopJump()
{
	// Handle jump stop
	if (ACharacter* const Character = Cast<ACharacter>(GetPawn()))
	{
		Character->StopJumping();
	}
}