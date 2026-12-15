Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416747;
	b=gpBgizRF/evS1cON5ruCDg/23pBuEszOd5ShwGc3nNa8jKnP5Z2z02IyoEk4mJGWypIH
	 DpU+fnTlnwHQYpK8b9cSr58xhvvjfPVgddK6mL0RpH2zgA2nOa1srgHQ6LpzecdKe3807
	 EY9xLK50R2QxSV3ucB34Q3h5IqQCdEszPBUmLL4H7xp/2BSPqoihPDdkzj7p6sgc9Z3Aa
	 jh+DnVFh6pQiIxDIZJw6UYztBojKPNZiBlx0Kmvz1muQ2vKnflrdjvvgqCygD3dOVALEF
	 Ar2Xbf4eGEZmT5w69I/gNZPtlXhn4hA+62/rc1Um/WrVKqEcDQbKtpcPZ2eio41Dpdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416747;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Yguc3kGi09BflM5vDVZ5oZeHW2pBwXtuHsSIHxs/L5w=;
	b=l+gm2D2H2eLuQu1fHFjhwHfMzcqt2zFvH0Ev/rD1CTCMS/2pmg1dbXo3N+S0YOFIy2kb
	 I/fneWSMhaTu7lpwUzOiAz2fzkAXOonKXTPcXHumUl+2cAuFeIGMVZf85DtcLqBuooS2Y
	 NHfxYPKSBkx3sVtbA1mNUksYX4prl18FetEFJZn/vBGbIlfVBL0Iw4LxgwgZYul+D9P4G
	 EHqG1dvQdxBpnWW4msUf1Yka2Su5qtLR9KVpm/6ETFlAjanLyMWkoekAPW0EGuL8cW2qs
	 RncUabWDx/uJLX3xwvzDtKj82SnwxEboi/JhID2Yt22yenNN2UcYXmYGW1QvyH2aB2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fA+TN5rv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3880606A686
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 10:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fA+TN5rv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 408C91F00936;
	Wed, 16 Dec 2026 10:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416747;
	bh=Yguc3kGi09BflM5vDVZ5oZeHW2pBwXtuHsSIHxs/L5w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=fA+TN5rvpCGW7oXJk83dYyx1NADBlFYU11H2GUbYnPU4AzgNDffUfOsuJ08Yy+ELq
	 0cMTjESf24g1S6H77WMWutaaYtaEFyHXYaaxUmZGk453OymG9PiSzuC6GAbi8iSIJy
	 xxij9B3Thdn6dRpfOSyhGkJja80O1oYndN5A0FW4io5jt5z6Vej6YstjTvaEvWDJwN
	 6IbU7XOPEGfdNGASKf+CirvQG5ThNEYjbSQJMxSUx9+TMQuMiF+5TrjCjErJFmkp3F
	 ammOA7NG45O8O48De6sdovfS7l7TQuRwCkU3Z3qu5jc8Lsnfq0wHr0yXHjCPyUs52Z
	 adrVDyA5i9o3Q==
From: Mark Brown <broonie@kernel.org>
To: Vijendar.Mukunda@amd.com, Clark Wallace <clark.wallace@me.com>
Cc: lgirdwood@gmail.com, venkataprasad.potturu@amd.com, perex@perex.cz, 
 tiwai@suse.com, linux-sound@vger.kernel.org
In-Reply-To: <20261214234318.9483-1-clark.wallace@me.com>
References: <20261214234318.9483-1-clark.wallace@me.com>
Subject: Re: [PATCH] ASoC: amd: yc: Add DMI quirk for Acer Aspire AG14-21P
Message-Id: <179734824220.5619.4239419485589278458.b4-ty@b4>
Date: Tue, 15 Dec 2026 15:24:02 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1125; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ozmuSWuyppRdhuWdiIsdW2BC/SPdGQ2ztEa6ELL0qXU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKV0jXkphTfubUudUOyxjwB4UNHJh1+oJGdufamRUXev
 wNXlry17ihlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEsrcxMuz8+m+FnPnFE5sf
 xeV6bPi++suSGSr/lij434h6Ku2x5ycLw1/Zir5yx5c63rcd9f3l6g8eny3V8UdekZfNlGvjMk+
 vJnYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 14 Dec 2026 23:43:18 +0000, Clark Wallace wrote:
> ASoC: amd: yc: Add DMI quirk for Acer Aspire AG14-21P

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: amd: yc: Add DMI quirk for Acer Aspire AG14-21P
      https://git.kernel.org/broonie/sound/c/13ad87234993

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

