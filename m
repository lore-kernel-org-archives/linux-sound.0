Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341242;
	b=OTXAe7FUWjpxYoQLhIReQ7a6I7WkFVqHlM2aQPsgghUgo6nKjYSVTZA7YWsmcAavhhV2
	 enSvYkbw6ke8ZspPtQE+Ir0SB/S8oGYpFZ+aSjuJAqK198k1Cw90HrMoKnESlQbG69zRN
	 BtRCevuTGKH1//Mh1AOpasyKO+KFt2H7mzPkJ3In+nTTmOVwL12pT1ydiIFnhmywDQJdr
	 yIn2ekXp1UfLRebdvkZM8YnjwrGgKNcG7CcpBgYwmvpSdvEjmGhfgHT+euIe7w274HZ64
	 WCVTqgbzAkNvEmY1NHj6oHC31TanE+WCGQyJNUJ7DwZsJUigGSA0x8JTznpjKD2n9ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341242;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=g7cQgpowjQ47hqJjhRK2PcDOExSouXjFmdmIa+lyqeM=;
	b=GYsiPJJDjaOK1R8zJ/Q5a0mX/0Ldz3ie0Z5HaQshVUk1nLWB9LHjYxCaaL0z5+vF3F+U
	 AJPuwoopv5SDyCARopvJ/ioHl+CyllAxJoLakSxxisEClDniKMeHaaO5AcCTNbstRy8if
	 gKJKKmdmvaA5/fHtbonWZtO0zWV4fM8479Kg/wBJo6XabBQUrTwyWZDKzl9H888iPBR1B
	 xj5P8VcX/sG2uVBoY+PHZ39FwhuV/f5LUjvlCOaA4slUQmfuXbJI+PP4bKB/CX/kGQEN0
	 6b2Lq52vE3w0/20fToqz0hK+rvIiGokQj8x+NyQw3ZB9qmxQ39fSmnSeOHOHbhiJ2tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iW/nCJFK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8877F606A31F;
	Tue, 15 Dec 2026 13:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iW/nCJFK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64AC41F01576;
	Tue, 15 Dec 2026 13:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341242;
	bh=g7cQgpowjQ47hqJjhRK2PcDOExSouXjFmdmIa+lyqeM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=iW/nCJFKznOc/n4sIyk5U4H0oSkJqlozUf0cyCTjuqlO6dL/LMZ4+a89Qqd27DAxx
	 2jBjgWWno8xnCq1Huueb4DRWh1j8YGOxZDGURBr7mQ8VoKDYzVBUATKREHCFd72VhD
	 49ScE1RrQBLYvwvjSJeuKl2v1Z/ILPtaXYpEbIb90FqOs+ESgkvDmlnirBV1u/vA+v
	 37oGb1wTmx4a174h7B779N5eg+7h2I7Y+N3jlmClMsy3LBEirvjlzXWaP7IB6DlcXp
	 G/0S16T2dwvoM1cxdWFsaqERHV0Fvmoy3W9oXp76CvZucMohE/xQpi0vdqfoE2ZpK4
	 BX/9yi6QXgUDw==
From: Lee Jones <lee@kernel.org>
To: Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
 Fabricio Akio <fabricioakio@gmail.com>
Cc: linux-sound@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org
In-Reply-To: <20261203-madera-spi-props-v1-1-5a1d8e3d5289@gmail.com>
References: <20261203-madera-spi-props-v1-1-5a1d8e3d5289@gmail.com>
Subject: Re: (subset) [PATCH] dt-bindings: mfd: cirrus,madera: Reference
 the SPI peripheral properties
Message-Id: <179734123876.68702.7044474627420261260.b4-ty@b4>
Date: Tue, 15 Dec 2026 13:27:18 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Thu, 03 Dec 2026 22:30:06 -0300, Fabricio Akio wrote:
> The Madera codecs sit on SPI or I2C. On an SPI bus the node carries
> spi-max-frequency, which the schema rejects:
> 
>   codec@0 (cirrus,cs47l35): Unevaluated properties are not allowed
>   ('spi-max-frequency' was unexpected)
> 
> Reference spi-peripheral-props.yaml, as wlf,arizona.yaml does for the
> Arizona codecs.
> 
> [...]

Applied, thanks!

[1/1] dt-bindings: mfd: cirrus,madera: Reference the SPI peripheral properties
      https://git.kernel.org/lee/mfd/c/91ed36f9288a

--
Lee Jones [李琼斯]

