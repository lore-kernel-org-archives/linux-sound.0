Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925077;
	b=xvohVKUXuF+xVLstuIy0qPK0+7fvxmtOV4+1TTGIsK1g9u3CjQVnv1IbXyUSnD59HNC6
	 OHkbzgsAqT1SBg5hSiwXaD1tEwBN1Q5PWNf73r9HTSBGg0auLGA4jSIoZXfPyub/yDVlA
	 QfY7CBLSqG0UNJOIDfALFWZr5ICQlq/xTVRYKq8GLn/FKj+J6gT8o5hk8X3XdBxtL9+Cl
	 Oh4W5XLMvy2XaLkQ+tkYWdjbpI3D+A3QU2X/NVjaCJ8R7AfE/GIvWnhnB/y+woD10h+UP
	 9tw1oMo1gczTWyiEs0/MDUDgDmdhAC0WlWBIqrTQNijzqetS0IAMxvSlU1DEJ3hhtjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925077;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QkxP+oHsEz47l/gHThWwIcUXAN7kMKAb5Xt2SL3vVBg=;
	b=m14eB/ScCLnff4JBVlXeQOjm2JCRuT/+06xyuoHws2TaoCg+ToG5XxVoi774M/42X8Ly
	 VOCMjJX3tvssoif9WcNJnMIXe5RM7pMOl0a1ujdzuYDz0+TR7TjKVcYyvnrC3F19jXTPc
	 aHc/CG/iAeFx955MkofzHV6RseMilUFx6nW04PRrEbvvSrwL2NbjApzyMrusXSO2iRWNY
	 ogLsbhi7ll9TboK94LWBQP7ZGopnIOUBp+ZOxNELbC+XoIbZ5Fh5Mtm7c0WzKV7y5KJwC
	 fHmpUTXM+uFDFRXJjf5h1Ke5E5+OuPHhMvdBCfFJjjrO2YkCFbf3IHoGyY1iB3bmRuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhbFrFCJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D27606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 17:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhbFrFCJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DA001F0092B;
	Thu, 10 Dec 2026 17:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925076;
	bh=QkxP+oHsEz47l/gHThWwIcUXAN7kMKAb5Xt2SL3vVBg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OhbFrFCJFtEmoPkcgruYxwaLMLrp+kBGANG8BKIjl91tFSE7KMhXfchye2IBcwkgP
	 pJXxpfPb5uHHPGE2n399ukYgw2ZJaTPWj8/qN+89+PxyiWICJWYVPXTrr9yFv7fOMf
	 3c5RV2K8cYoRTgdAQvN6vmoOwZCACYbWTOICbj5pd2fbfR5garGu2AA9zdpitXe/y2
	 DDXzrFHGF8Xx/fujgu6o2AD80IatLfw/aDLks7hXDBG3ZAWYcFjB9vVd8W+Y8tXCI4
	 MdW/8VlH5zGaUMaHhFN5+jEKw/ZEscf1o/HaCA98riqb306bDluW0CMMQuNOxB/YHF
	 gME9+/+ZUxDPg==
From: Mark Brown <broonie@kernel.org>
To: linux-sound@vger.kernel.org, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: kernel@lists.opengamingcollective.org, lgirdwood@gmail.com, 
 perex@perex.cz, pgriffais@valvesoftware.com, superm1@kernel.org, 
 tiwai@suse.com, venkataprasad.potturu@amd.com, Vijendar.Mukunda@amd.com
In-Reply-To: <20261210042859.3745064-1-derekjohn.clark@gmail.com>
References: <20261210042859.3745064-1-derekjohn.clark@gmail.com>
Subject: Re: [PATCH] ASoC: amd: acp-config: Add DMI override for MSI Claw
 A8 BZ2EM
Message-Id: <179691471894.176092.11753704757655273261.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:58:38 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1142; i=broonie@kernel.org;
 h=from:subject:message-id; bh=jjclL+xpA9ioazJtKOOzjJhBBdSo739lrD7DxeY1W5Y=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlnk2o/bbnoGnxD9m5drFLxRQv+u2XD+1/Ne3VHI7El
 W38G5Z87ShlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBELtxm+KcdX3Db6EPm2nu2
 HVMuZE7PTRSYzCpx+mRYWswUP9l1pvoMf0Vevlv9+p1bfOjbT4cbdZnv9p47PkFJ+U6n3pTQq2v
 51dgA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 20:28:59 -0800, Derek J. Clark wrote:
> ASoC: amd: acp-config: Add DMI override for MSI Claw A8 BZ2EM

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: amd: acp-config: Add DMI override for MSI Claw A8 BZ2EM
      https://git.kernel.org/broonie/sound/c/06782353e43d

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

