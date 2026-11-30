Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123834;
	b=NSvf0CWMeKyasH/vJ+RI1IjJrGEZFm5a6mh9zKDGDNXTl+VtBjrPXUvlfWNUB4bHYGcT
	 7WHAVcMPqC91ooaTkXE7VmoLaVh1HPxr0Wl2gizR38WOh4fuXP1O7QikxUxiOGlMB1RE1
	 wpfjvTTy4wzQorcJVA+14o2A5n//jU6m1pSKU7DezEmNS+6W1ExdP7OZjpyAMd7FiG2jC
	 7yUacQrYhDbufL8SfZcf9JlebeCcHM/Wxezxbn9E247IJxxRLCE9PqTc+4hwCXjI2oDiW
	 v2T/K1i1Sa41lj7Z1V5kh36a/fHvksRd0iYIl9YzkiZjXNPe6i/5yn19m+CtD34+U4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123834;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MUj4wFtYloy7Gpl6OZWWXn4sz/rVFLJG0ilLs1J+frA=;
	b=EWc906tLLkCc6cacedvle9ESQxNNhm5PXjpxjWy311NwFvipT9Ad3/+Q4avmYAQCUAZv
	 IjO7+WqBj/KojV0Uj4CoT7ZdKC183ATdBSb7LBEKcJmh3TLBBl7LDStsmUnhWZjFDxXQB
	 CXBIYZzjRMRsxaHwjIcaBIXOxmi+WJ4rN2L/T51fBphkLtmwf5wH9ICu+I5Zhiy4XKUDX
	 nMX0AKIiwvonqcKA2EKD0124tXsZbzj3oDK0z4Xc4Wdp1tx4d+3tgjVH7VyQ2GhOWojh3
	 rgcFLADD39PPyj+NDPPoovjkv+3kVX4Aos7aCwwzRJXBpmv8FScRxoaQOGsL8ydmhZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tka1B7mR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C820606A320;
	Tue,  1 Dec 2026 11:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tka1B7mR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 569DB1F00893;
	Tue,  1 Dec 2026 11:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123834;
	bh=MUj4wFtYloy7Gpl6OZWWXn4sz/rVFLJG0ilLs1J+frA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Tka1B7mRbka0FyOK9/tg3YAdH2KR2AI0fxHFg4Ke1Lej+0ZZ9uBPXdgijdz7WCmAK
	 VKk34voEY8mehstTwvXD4n5nGiK5wGDaZfG6ifSNiVebXcvnsa6Se6HIr1hozO3Jkw
	 w0T4koQl/DJDhF05U2rV0bTiDIbSvnxiXZB5p81Lf/wyjN1bPK2kYoMVFNa274f30M
	 48NwpCLAU5gPqO8Y+DAQG7LztrgwrN5lz4w9uDHf1KE1xZMubryd8M9UbEXaPsnKTe
	 oeZxE1QRiq0ol7gbrHn/r6kOPfXrnNIwXCMYa+Z66KFS06phaUwvG3461SZoST7UPP
	 rzxmoVrQTe90w==
From: Mark Brown <broonie@kernel.org>
To: Zhang Heng <zhangheng@kylinos.cn>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261110025236.206625-1-zhangheng@kylinos.cn>
References: <20261110025236.206625-1-zhangheng@kylinos.cn>
Subject: Re: [PATCH] ASoC: amd: yc: Add DMI quirk for Acer Nitro AN515-46
Message-Id: <179606161001.253439.16969485634548190500.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:00:10 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1120; i=broonie@kernel.org;
 h=from:subject:message-id; bh=XUPmueufljpNCnHzLPtUAnf0Fi5vsz+r7vyV6lTN4is=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL51mxf/p8pZq7FRq6eDxuvflW09XmwvjTmuvPq+9t1+
 rp4rx3Z2FHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJZN9m+KeygCFJNfGUpYhy
 utmj80Jc+bNjN31qk8j8wZK2YNGMf80Mf8Uzt4ZeDDkSdD52x+TFB3tbz7KdbL3zJJ1JLYtR/6Y
 rKwMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 10 Nov 2026 10:52:36 +0800, Zhang Heng wrote:
> ASoC: amd: yc: Add DMI quirk for Acer Nitro AN515-46

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: amd: yc: Add DMI quirk for Acer Nitro AN515-46
      https://git.kernel.org/broonie/sound/c/874d50f9be87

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

