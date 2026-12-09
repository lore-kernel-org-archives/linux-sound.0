Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850965;
	b=csz0Djey0fCZx06OWj5syaO9Y3YvVJCKN/T6qIafltlwQSnjKMIZemCyUe6/V+WWsvhF
	 DQSC+F3bsytc5i4nS1g6msMQtSA9Bsdz84GMPNPb7Xi2Fy1ynDQOUz18SohtXS5mrszV7
	 hqI8Hy7Y+9az29mQB4aW0xVJtMby/+AM3W2uR9wtXjeTg3HPl+eaCLop1BcIAEwXgm6yG
	 SngX8fJHrAJgvRvfUqbPIg1M9pjfCy9hu3Oi5Fk3Gz6D7A96P8TEg6wh5/YWFQtYr2lZh
	 WlbUaS1ki2VF9yKP0LNX3OkCV+RluMFXCf783G9CcJEw9LCZX/wYI84WndM1/8HCPug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850965;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UFJjiB+9iyHyE6APjE17BJ308Q4WDwE41GhwRpLQx2I=;
	b=MZfh6VtEI0KdBr9ss8f1km265f7m3vIto8QYuhUZSX3htPEKBRGpq47OqkIYso35NGki
	 u4WLUPYgRDk0Uk2EShBZxg1XyFzp34QQaWLWfKj6tE19Bj3DKTIptqBpXNUWqvH6Kt1sg
	 oH+0jGbPayVEh7RTY6OIFg0UIet49bBL5MEsXhnHPJ1zP/JMSSt/56bW4Ffps7MRQdudD
	 nvCCkWP3XYxyguQUlw6TCEB87tQUfbM5ja/yURDmquycNnk/x+z4L6b5X6/yPzW1DS7XB
	 ElBehoAM+NXasoFX0TydpbpGmETUPnmJW+qK7NNtEollmXXNC5siG4Yt4lg56eQO/JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coZsqpsb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E630606A31A
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 21:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coZsqpsb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3794C1F00A04;
	Wed,  9 Dec 2026 21:16:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850965;
	bh=UFJjiB+9iyHyE6APjE17BJ308Q4WDwE41GhwRpLQx2I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=coZsqpsbRzib3V7YKndBb5e8n408F5rvrmnunnZfG+QjBh2CMeHnoA5eFLcezOmiC
	 XxanTmKksoydA7hVUr/D9aYF6LgPElT9y9cVaPhtmEujnNBXpr6Av1gD1y9nAdNGDU
	 iZe1xMW8zQV1XS6r2+TfX2huL1mfyggPe8c/rGDKKe8tyOKBP7nJ6t+LTirMx0okrC
	 I8wkd3xAosYQbB4z/cR98QjTFpXGjeQF2ygFVTvxxs2hMmVZsHf9/CtR6DKN9wZl+R
	 /N43JJlOo30VB2tAA2p5woUoKlibZ0O8l/eP52kZZMukbk+n8VJrRRxILbh5fyLCT/
	 wFcBc/BFC+KdQ==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@nxp.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Shengjiu Wang <shengjiu.wang@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261207114322.491638-1-phucduc.bui@gmail.com>
References: <20261207114322.491638-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH 0/2] ASoC: fsl: fsl_aud2htx: Simplify resource
 management and error handling
Message-Id: <179684280915.65207.13567673868567982370.b4-ty@b4>
Date: Wed, 09 Dec 2026 19:00:09 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1461; i=broonie@kernel.org;
 h=from:subject:message-id; bh=3+qpwL7D+hCxqv03lZIQ4qS0pWkujRFzarvVVN40qbA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIljwqeWrJaQ3lP7y2rkwtCj5ao1t685iSXGaTeZHTqG
 dvrsNS9HaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiITA4jw2s7/vOCJ588ZfKf
 L/mJ51s/J9uKBl2+k1YPe2/8KfX56MDI0NP1e5m6RNL8LlervRa1Ir3LsmVPHr+xV36veNhizwR
 BHgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 07 Dec 2026 18:43:20 +0700, phucduc.bui@gmail.com wrote:
> ASoC: fsl: fsl_aud2htx: Simplify resource management and error handling
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> Use devm_pm_runtime_enable() to handle runtime PM cleanup
> automatically and simplify probe error handling.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: fsl: fsl_aud2htx: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/22cebd48f093
[2/2] ASoC: fsl: aud2htx: Simplify probe error handling
      https://git.kernel.org/broonie/sound/c/697eead7a423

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

