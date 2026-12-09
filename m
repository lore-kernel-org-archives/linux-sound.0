Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849965;
	b=0bn2FrdEYsddHYho/s2ZK15ggL8jtkUytqRbwBezBRElaOGnKaqJxFlE9ozh60zo1neP
	 06ennTtT8XjorjPZNAFVkqiPglYZ1oKetXY79Ez4AsRDZ7LZKGyy2FPafo7kZE7U/Y1x3
	 lO100ObV9mTlcQobixHwj4OJzDeKFHQbvkDODCJ+dYY4nJjKEuEe4LIc67AAtGO34suQY
	 Oz+JAIuEq4VT7YEMw1FgO9FowTr/tDTeK5vUZ7iqo1G8XGV+3JCGwQyXLSBj8HFBNt2Xd
	 u3y9a0vIvQVDc9f8ZnzIUMm6e2RBQFw3sk1CxzGM8fkOArlZCLD/EM3DOUTuq+vdA8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849965;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Qoj9SY/UaX0xVjobQer+84edlY7/1P6p2NAxfDA1RYc=;
	b=uKO1YJHMAEzLPie/L6nuLefWLnF2qUuM3+vQX1byzC/FGXZmRnqang9WEiTmfNYIqkWO
	 0+8rTpnFdOgvO4BxSUe8vs1hdhNMgV95mkW8FxpiaZfk527+RMSa5P9rRwuPBi0fUZFW4
	 Bo/si5KFpLGuMKdfA5xTWrxPslXZmx2UYD7BhWZvhSkv4hPMEcR6qrHYQkeoGc+efJ80P
	 JR82MWA9cx7d5mTo08BSjKjRLDZwk3fKten9QrBiYQ+SSLXCREi19GFvICOUqWyDg3WTe
	 1aPy5lEGHEjTm7zZNpgPHqPjfz5N1kTqL0VvbSQj9xJoT4ovNrqtlXVC55WEguPNMOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWaN4DK9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A9A606A323;
	Wed,  9 Dec 2026 20:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWaN4DK9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E52B1F0092B;
	Wed,  9 Dec 2026 20:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849965;
	bh=Qoj9SY/UaX0xVjobQer+84edlY7/1P6p2NAxfDA1RYc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZWaN4DK9XI0RPNV7mKnJoXn0xwa36IRnRcu/366VSxDoweOzGN09I0Kml+ZlxbHiO
	 NUkmHnBhHAgUtt+41vtse+97ZKd1tYUTx0zipYQ6x9fSBz9EUENfGGUXT2PIgVlEqR
	 h+aVYn/K79F6UbIgBdo92I7sSM7WxbySsZDaMhFgw2ZaU9biqHxOOglS6Fk4+Css8O
	 CkPAXkjuPBiGpyqfn/tKS4rNNpQwpjQ7xyJB9Hy2Ola4Wx+rNXGf2aEhfF60KX2wgD
	 MHNHzURGyQyYPNcoNL5Y15uY5txvbRszznBSsmoy9Tu1cDNlq5r3RVQesyHq2gmeGo
	 qd7zPMLKruBlQ==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Javier Carrasco <javier.carrasco.cruz@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
References: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
Subject: Re: [PATCH 0/2] Update email address in MAINTAINERS and one DT
 binding
Message-Id: <179683684008.65207.6550699555319077629.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:20:40 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1379; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ghDcCrnYAfYIsaZnr7VkdXI/FAOM58aOgmpgO+LJm8I=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlD2qV31o6wz30ybQnutryrtrVysEvJlwxcpTc4/BlZ
 79d4k2vjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExkgznDP4PSp/ahK+o5Ug7s
 /33e/QCfSbpVyZIV6/Zn3btpJOTG4sLIsFIua861jX5HXb+F7lnD3NoyL0xUb2VF8tWr7yYbiXp
 M4AQA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 18:05:24 +0100, Javier Carrasco wrote:
> Update email address in MAINTAINERS and one DT binding
> 
> The listed address does not exist anymore, but I still maintain
> touch-overlay and the affected DT binding.

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: dt-bindings: xmos,xvf3500: update maintainer's email address
      https://git.kernel.org/broonie/sound/c/0d5690b669d0
[2/2] MAINTAINERS: update my email address for touch-overlay
      https://git.kernel.org/broonie/sound/c/f73788074366

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

