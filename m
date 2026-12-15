Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416820;
	b=2p41ylaUDwSFeqWVJQgE9E3KkAVNaJ/inx5VDrWX6kr9feJwFhWHC762AKH0OND+HAkp
	 YUH8flvFTQ24D4zjxPYWQakWBes6VIJ3htDE3R9/BmAJZFBtHxaZYRHHLbYmrQPyQrbb2
	 THOpu6gRTLsbnicf5oeOxhUNM/Sh6hKNCMIj9QA+WRp4zIJ7piukEoy86EQsw/DpBGZMa
	 iHkhUBsT+52j0ZbA7Cdf26e3p1yCVWwRkSXpddQhvksZ2VKGOQmzi2fugIXHaULhhX8jm
	 Q7DjPbieIEELhRNhvocqJDwPe2MFiZRtao3swyM2iejSPyu2YLAJVaSSPUgubFnc2Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416820;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=59/IpzVdyvVVl8IHmFNZB2tss6WkcGRCReFOe7wGg0I=;
	b=JK5n3X5KAjD+DghlewcSm7rCfxxiWtD9CuLkHdK9Ge2EsQHbnTepO/xvw5HZcTzcYDCA
	 dZUwJpLzIk6UVHYbEL4sSbfufnlpJhz9PPOIi62LaHBXOiLlKq/ZsN55Gmklt+c2WkXD5
	 CfrnGtJAKlWKAV2Um63usEzk2wjupFLCKYmK1R14tVaQ0o5n8txQ0EzDTq7btEM+sFW10
	 1aPYUSY+Te9QSDUIHQg9oZqIVfIqUStJXYPH6OGL8Y0s1QpDfvGW4uoJ/xLazEmKx6Ni1
	 AkaKvctxJsg2uFF3Ib7DL7z5Vgvp/0zjppCmmfZzL/zo5NndGjyCbI8tm35SyixPU7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVPQCPB0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CEF606A322;
	Wed, 16 Dec 2026 10:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVPQCPB0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF0E11F00936;
	Wed, 16 Dec 2026 10:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416820;
	bh=59/IpzVdyvVVl8IHmFNZB2tss6WkcGRCReFOe7wGg0I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=fVPQCPB02yG3tDbcvXAZA5Ur9/DbJuP68i1HDepSshvBhZ/BKRdl5mXAnNYOeYh8T
	 P21u6c9NWZpOhOWpsxj/i8j5tSThcEmC5IMCmDQZ4mQT2dU6sgYQg6dN2omqH+lmyS
	 wOS7de1QFvTibFUldeOEMpzJDQyVmtPdvmgAiFv2Ky4E3wSwTug/BHl8fpQ/sLDQXC
	 0du/gwfEy33qjcLAqBOaPn7ddqGTC0bxU2CpJpzb68vvJY5lbCN8XOFq3bVrFWVhZx
	 ylK57J7gRqKSdV1kD6Y2+jmRF+LaMGw+Hy77McXBxO0mLCfRPv+ZPiv/SQcj1qre+Z
	 Rw7QkBJ/I3akg==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shengjiu Wang <shengjiu.wang@gmail.com>, 
 Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
 Nicolin Chen <nicoleotsuka@gmail.com>, 
 Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
Subject: Re: [PATCH 0/2] ASoC: fsl-asoc-card: add MR-NAVQ95 support
Message-Id: <179734272710.5619.9228932015360271364.b4-ty@b4>
Date: Tue, 15 Dec 2026 13:52:07 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1668; i=broonie@kernel.org;
 h=from:subject:message-id; bh=FAWvWFjq0b1dTt7jK2mKnGP57L4UpRkm5Z+3lMoH2oM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKV0gv0/d/qadv5Zl2taEmQUL8V3F/7gtcz3TlWX+DZj
 f7NU393lLIwiHExyIopssRlcb+sL3m9hu/gwjaYOaxMIEMYuDgFYCIhhxj+ynoGpV/hDWwMZ2T7
 pfCiuzjf2fTr3l8RnJdPuK3qDWJQYPgrPjuuWPPKOvMVO8vlzKu2/NwZsPxwZXPSidwZ4ac3LH3
 GDAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 15 Dec 2026 12:58:09 +0200, Laurentiu Mihalcea wrote:
> ASoC: fsl-asoc-card: add MR-NAVQ95 support
> 
> From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
> 
> This series adds support for the MR-NAVQ95 WM8962 codec integration in the
> FSL sound card. The codec's XTI/MCLK pin is tied to an external XTAL (as
> opposed to the SoC's SAI MCLK pin, which is what you'd normally see on the
> EVK boards), which is why we need to change the PLL ID in the sound card
> and why we also need a new compatible string.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: dt-bindings: add MR-NAVQ95 WM8962 compatible string
      https://git.kernel.org/broonie/sound/c/b15aeb325e02
[2/2] ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk
      https://git.kernel.org/broonie/sound/c/74082fff3795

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

