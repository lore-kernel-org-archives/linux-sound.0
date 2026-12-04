Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648150;
	b=dkjOK9jA0A/lzQPNP1Gvvjm0ezL41Tf4wy0+Lh2d88lGwbOx9MWMc00mMIUfyVOtKCsS
	 Zz5qvEQIr+vH7fYrlCqgWHBKMtaDaa+u2jZ/Y/qApfplyFt2c3mnsWy+Kt5aWrxKAYUot
	 h84+iOtMeyWB/DjxDz5ZMSkPE/ylzscOEhVFHWdLVVTZSOeY7YP+6WxSrVlnBZ9AowLbs
	 Mw80ubkgMy+scWD0TY+mk0j4BUHr4vhEiNwxa9BTZUQtjN9iF4kUdlEfYXnwud2jOIMkw
	 6kn7l3RGyyVDHmm9h4bvTx44Rl/uUf9dTXoym8OfUWVGJzej4zDq6iaLYit1j4scbAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648150;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BpAdgxpeThdMPvk2/bX7j06+fO/PjTT7O0iKq9WhBP0=;
	b=UQvV5lsOUS4vdShxm3JzLJ85Wsvd6JcPe6lTE7yf/goG0tzRZYTOMRl90d7aGQGYjk9W
	 ZwRiIXR5+2JY4SEvSr1aYp8E2Ok+9AQHOYuXt8+fgu2wiAa5oKulMUR6UmswcuodjD0Ms
	 yVG8keffhCDK/zhlg/PyJ4kIAu2nL3Vj2vQlGdVc+Z4JAvm0qiEgeqYwFutb82I7DL9ao
	 eWcsIJD77RMAxh/VZoWqN5SSqRRPZlBtf/XMrfLYIVpGsxwFwxG6VwoZ32ZOvIJVIHAOt
	 uXn0U6mF0gOHyWY79MXdSC95WImKSRitwQBCP8JxNyrzIpK4dRMaxOdDfdaqrz6DBJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLy2FeK4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F45606A332;
	Mon,  7 Dec 2026 12:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLy2FeK4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FFC61F0093B;
	Mon,  7 Dec 2026 12:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648150;
	bh=BpAdgxpeThdMPvk2/bX7j06+fO/PjTT7O0iKq9WhBP0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CLy2FeK4/AYhYOeWu7SckOhNTAYvcoAT4Eb6ATc8B9PU2cCDHSHPOZQCQ0DjqnmFs
	 NUsCuM+ocQRegQoHjNmqSB4MaMIS0kIjxyII2R26dJDbeHIjCThNrfQ7OtV38W31ut
	 8mfcmCFaOdu03anveMD+5tBs87pDHfU+83fD+DfdiCaSfxYHAHFucMExPRukc2cC5g
	 pcX9YIiaGgh8L9zu2BDsqKS8wtJvJvPP4lUTSQeclpoqoqXUhlQkhS6HaoQFjF30JN
	 yOJKo8tombkVYFm0BJk6WdS08oCNSmAJ4znemRcbzC/VbvGigs4e1tRRTNjbEdf3Cp
	 LQFDbiru03EKg==
From: Mark Brown <broonie@kernel.org>
To: shengjiu.wang@gmail.com, HyeongJun An <sammiee5311@gmail.com>
Cc: Xiubo.Lee@gmail.com, festevam@gmail.com, nicoleotsuka@gmail.com, 
 lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201143357.2034973-1-sammiee5311@gmail.com>
References: <20261201143357.2034973-1-sammiee5311@gmail.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: Set firmware_loaded only after a
 successful resume
Message-Id: <179640766196.164407.4605590004601320199.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:07:41 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1152; i=broonie@kernel.org;
 h=from:subject:message-id; bh=OaUD2mg9yskVzVKh0eNSAkYgeSGA0O4Bl0HhLRMPK5E=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1lz6yLvXR3BGC8vLc6l7LLTlUpZrXBbKYtq08rH8t
 2XBHLOfdZSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAihzoZ/sqs4Vyjs60mRe7T
 X94ZeptX/khvX6qntvW/4Yfjq7TU1q9n+O/0KT6wIPzEc6s5Hfv3HQlYo2Ns8XHSjusv5ly03W7
 jz8AEAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 23:33:57 +0900, HyeongJun An wrote:
> ASoC: fsl_easrc: Set firmware_loaded only after a successful resume

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_easrc: Set firmware_loaded only after a successful resume
      https://git.kernel.org/broonie/sound/c/4a1aba941003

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

