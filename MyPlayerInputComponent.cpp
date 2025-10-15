#include "MyPlayerInputComponent.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerController.h"
#include "Engine/World.h"

// Sets default values for this component's properties
UMyPlayerInputComponent::UMyPlayerInputComponent()
{
	// Set this component to be initialized when the game starts, and to be ticked every frame.
	PrimaryComponentTick.bCanEverTick = true;

	// Bind action events
	if (APlayerController* PC = Cast<APlayerController>(GetOwner()))
	{
		PC->InputComponent->BindAction("Jump", IE_Pressed, this, &UMyPlayerInputComponent::JumpPressed);
		PC->InputComponent->BindAction("Jump", IE_Released, this, &UMyPlayerInputComponent::JumpReleased);
		PC->InputComponent->BindAxis("MoveForward", this, &UMyPlayerInputComponent::MoveForward);
		PC->InputComponent->BindAxis("TurnRight", this, &UMyPlayerInputComponent::TurnRight);
	}
}

// Called when the game starts
void UMyPlayerInputComponent::BeginPlay()
{
	Super::BeginPlay();

	// ...
	
}


// Called every frame
void UMyPlayerInputComponent::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);

	// ...
}

void UMyPlayerInputComponent::JumpPressed()
{
	// Handle jump pressed
	if (ACharacter* Character = Cast<ACharacter>(GetOwner()))
	{
		Character->Jump();
	}
}

void UMyPlayerInputComponent::JumpReleased()
{
	// Handle jump released
	if (ACharacter* Character = Cast<ACharacter>(GetOwner()))
	{
		Character->StopJumping();
	}
}

void UMyPlayerInputComponent::MoveForward(float Value)
{
	// Handle forward/backward movement
	if (ACharacter* Character = Cast<ACharacter>(GetOwner()))
	{
		Character->AddMovementInput(Character->GetActorForwardVector(), Value);
	}
}

void UMyPlayerInputComponent::TurnRight(float Value)
{
	// Handle turning
	if (ACharacter* Character = Cast<ACharacter>(GetOwner()))
	{
		Character->AddControllerYawInput(Value);
	}
}