Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817107;
	b=G+mVzFkgcsqmeOUh3PY7agiW6yj5J6zuqPkFrgeRk4W518OZ/NEklIH5jHsu4LZCMmbu
	 CGlGtJs0C9PinRI5sBZScCyoz4OIyk2phHpzQO6M28kR8L2AZ/4cjMCXy3jrwV7b3+thR
	 /fPYD7r3QmVSU1YYr1GtjWWkVQWQiPDZ2Uc6vKyM5x3XPZMhp3Y+dpwIAFx0F013wlLZu
	 Ao6JXC36fpdoM8Z+BcdFjfvNRhX2/BkKQQv4K9hBOw/FRzNy4vXCa2LU/JZ1/DGskuGFr
	 aXjq11SuXTRRpX9JD0CpwK/3U8djsmwjSsorN20ict2RC+fiHSkRk/HaWDcCvQiaYUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817107;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kurDPbM98N5k9nui9M2j+Opxcx3fZApibqF9rUikHJc=;
	b=pjxnSBwHTGAYmWp9+l+ZYuSMs1CV0ZdpTCpHYTO7TjvDJDn6a+6VDUthRAfKyzjiXVqt
	 +LwelPgyaBizCHvaTq6dpz4trt10IXjBMDU+PKZY/JJmLck4rptbUVCFRP7/yd+qAL6BP
	 GPHepTkEIU0YzQDXPX+gnAHvER5K/arAMaSFCxtJXcqI2hpg/TNaPdytzGMo4FsBr4vHC
	 L6JQfgjmXeVSx95aTeY6pPHRbSSbAU6IJcXMFIlgEECcMW2J6ifOe3KMz4YmfMLDpugOC
	 j4cS/00TXPXT5a1m7zvEKnRDl1TJGoklK67U6VbBtZbhAUaj6B5BmI/42oAr4Xmh9iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0uoj4+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296D1606A32D;
	Wed,  9 Dec 2026 11:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0uoj4+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE2A1F00936;
	Wed,  9 Dec 2026 11:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817107;
	bh=kurDPbM98N5k9nui9M2j+Opxcx3fZApibqF9rUikHJc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=C0uoj4+Sca39PnQXdP7mzfjvRHOdCQcQAXBxJc0hkOCqAbXAQO6coCJDaXWdzmvaB
	 BFoRyJUMwpTBZ2CJt42sCHLVb2oNLeIUD3AP6lhfb5Oh+RyMfECEJpl2u7EoLq0gAU
	 gvfgEVYb1UxiY7ABse/ZIpV2Argjz9vUZvYQ8w0iL2ZxtmmJ9Kej9pm97tgHpcQadp
	 Wi79tE6MqopkNDeYmrWT1TYLv4OmSr3/wI9T8gLPO9YCSWmpS0RK/T7rQvdttFsKvg
	 /B5ftvz4NCFZ7MJZgqo15WzUIqvQuqQlwx5kgUYccqIVrhlcoVHzhJppio033xKfOL
	 I3lrx/jnLouEQ==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Geert Uytterhoeven <geert@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, 
 Geert Uytterhoeven <geert+renesas@glider.be>
In-Reply-To: <65d4068e5d8fe3d201083e6a51585599c9906776.1796374706.git.geert+renesas@glider.be>
References: <65d4068e5d8fe3d201083e6a51585599c9906776.1796374706.git.geert+renesas@glider.be>
Subject: Re: [PATCH] ASoC: codecs: SND_SOC_LPASS_*_MACRO should depend on
 SND_SOC_QCOM
Message-Id: <179674952107.6344.4534002929471679774.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:05:21 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1154; i=broonie@kernel.org;
 h=from:subject:message-id; bh=iTeHJBXKYBiyfqfhI7mhdDcrlPfwJ59B26PTjTDlUZg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlHc6LPv6d5KsnvHhNhdRnlYLDLIJrM2f5dUiWW5qwe
 xibfNrbUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIlwvmb4nyKw0PQD75udncXP
 16s+WqnNw1Rvc8Hj5LVQw4jLEku6KxkZljPt0lO/kXCN403XFR4VY1W3RcvifrfnmdacDPwvsF2
 ZDwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 04 Dec 2026 10:02:35 +0100, Geert Uytterhoeven wrote:
> ASoC: codecs: SND_SOC_LPASS_*_MACRO should depend on SND_SOC_QCOM

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: codecs: SND_SOC_LPASS_*_MACRO should depend on SND_SOC_QCOM
      https://git.kernel.org/broonie/sound/c/3c53ee4f2a86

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

