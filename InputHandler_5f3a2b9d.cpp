#include "PlayerInputHandler.h"
#include "Components/InputComponent.h"
#include "GameFramework/Controller.h"
#include "Engine/World.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;

	// Initialize input values
	MoveForwardValue = 0.0f;
	MoveRightValue = 0.0f;
	LookUpValue = 0.0f;
	TurnValue = 0.0f;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Setup input component
void APlayerInputHandler::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);

	// Bind movement axis
	PlayerInputComponent->BindAxis(TEXT("MoveForward"), this, &APlayerInputHandler::MoveForward);
	PlayerInputComponent->BindAxis(TEXT("MoveRight"), this, &APlayerInputHandler::MoveRight);
	PlayerInputComponent->BindAxis(TEXT("LookUp"), this, &APlayerInputHandler::LookUp);
	PlayerInputComponent->BindAxis(TEXT("Turn"), this, &APlayerInputHandler::Turn);

	// Bind actions
	PlayerInputComponent->BindAction(TEXT("Jump"), IE_Pressed, this, &APlayerInputHandler::JumpAction);
	PlayerInputComponent->BindAction(TEXT("Fire"), IE_Pressed, this, &APlayerInputHandler::FireAction);
}

// Handle forward movement input
void APlayerInputHandler::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		AddMovementInput(GetActorForwardVector(), Value);
		MoveForwardValue = Value;
	}
}

// Handle right movement input
void APlayerInputHandler::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		AddMovementInput(GetActorRightVector(), Value);
		MoveRightValue = Value;
	}
}

// Handle look up input
void APlayerInputHandler::LookUp(float Value)
{
	if (Value != 0.0f)
	{
		AddControllerPitchInput(Value);
		LookUpValue = Value;
	}
}

// Handle turn input
void APlayerInputHandler::Turn(float Value)
{
	if (Value != 0.0f)
	{
		AddControllerYawInput(Value);
		TurnValue = Value;
	}
}

// Handle jump input
void APlayerInputHandler::JumpAction()
{
	Jump();
}

// Handle fire input
void APlayerInputHandler::FireAction()
{
	// Add firing logic here
	UE_LOG(LogTemp, Warning, TEXT("Fire action triggered!"));
}