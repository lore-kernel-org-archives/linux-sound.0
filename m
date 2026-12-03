Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328664;
	b=aSr1xgc82XtJ796cZcKAqlcA5xTTZorEZynTPl5jksra8YOt35BavTv1RinfBT3u9kck
	 +DlBeFbhhBKZ7jEh8K1fuJTIUX4wthYwSsEJY85VoksipC4zqEJyqGyvruEODF3Bk6Xta
	 WKLolc+AuZN8IaEd7xPnzFgnPmSQHPGTI5iwQwKYB+w26w4QrynHKqP9TloDgfJUWM4eU
	 k66UcrXUL1MNldFTfuhu6IRKI85HzsEOY6JH/nnSsychYdKHDkgsppKlCkjLSabrjUN32
	 yPEHGu+WxH3kWFrLCpSog4iwZ/0CBexIqAvktyWGPVa5arihB/kSEaTXyCHFWBUamVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328664;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=A4ChMCECNmtUOCXpUcaaSHSmoVaF2JzaQmbLLtN2XXQ=;
	b=Au5o/zcI1r9H9NmFz2mBj2BxLdTqYdc3+yP+h/Eiekx7VHkGBtJ+KmU1cIO7suHegjSs
	 z1eB8HtPWZmS0VtmcBNVr1w0kviNbMzGTj2kjM5PQ/6WcyVVaXoryVXKM2Kj5lPodS3lA
	 tClP5Pln/uGUfihiRGFf7kU/ss9QJFJbKGEKAdmYY4DNE2Si4TGhYtU6u6emosubls8YM
	 9FF1IAQthcHdIBrx+yg2zpdCOb3257h9NdavNBiEtzvyjVptqIkOHYDtyS0tW21zDeC3e
	 w7Rw9l194/fOYqEbk3MAbLLiwgw4Spy3yf+X/CesbJ+tr5PohB/xJWQQ5cnttt/ZBhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjKXysnr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C1F606A322;
	Thu,  3 Dec 2026 20:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjKXysnr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE3CF1F000CE;
	Thu,  3 Dec 2026 20:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328663;
	bh=A4ChMCECNmtUOCXpUcaaSHSmoVaF2JzaQmbLLtN2XXQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TjKXysnry4Zf2LaoASz+9eo2ArIvolj3yAlvt8NVEgQTjicTO0EXm4yPkH7YeC8UR
	 AfeiZnQFp0dRXR9rfuel4/YdYp5qbAFilK0oQWl7YvnCr4OKl1wMDsGsf6GtSWozEm
	 qQcG2WJsBR85CYpFRP8lCwvyof5rWwnte4WbVNm3/4ZzEH8tMNpw5edwQPbYhrd7Xl
	 U5gJcJAQ6qad1GfcBxyi26JBZaywJXuUtVihTaj6rlOh1HJsuNKvgiWml+zsxkDEc+
	 OWF2Hq7iPNSFcRk7KaKKsnfgn09mV02bltgoptQ/GBeZsIQTrDcIlLFzJQD309GpGL
	 PybwjalM/BEOA==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261124-b4-sound-qcom-x1e80100-allow-ucm-channel-map-v4-0-1197ac8eacd2@oss.qualcomm.com>
References: <20261124-b4-sound-qcom-x1e80100-allow-ucm-channel-map-v4-0-1197ac8eacd2@oss.qualcomm.com>
Subject: Re: [PATCH v4 0/4] ASoC: qcom: x1e80100: allow WSA channel map
 override
Message-Id: <179631493709.72655.6812866275760122354.b4-ty@b4>
Date: Thu, 03 Dec 2026 16:22:17 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1764; i=broonie@kernel.org;
 h=from:subject:message-id; bh=zT2qpc17vo/fwqrL/8t/UCB+8Gl0/bWUAOOvfO7iltc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFz1zoPXApQCY+KjOyfPHSa9s8GCROqHGcsJm1T+Xar
 thjM2dndJSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiW94y/I//8v6b9VPJxtOn
 hQ+Y6PluniHcxPC490SdhfXHt2Fp50oZGQ4LfI29qC2UrcFwPP7D/1/+lubu3YcEMtUvn3raL9E
 3lwcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 24 Nov 2026 12:57:21 +0200, Abel Vesa wrote:
> ASoC: qcom: x1e80100: allow WSA channel map override
> 
> The x1e80100 machine driver currently derives the WSA RX slot map only
> from the runtime channel count and programs that map unconditionally in
> .prepare(). This means userspace cannot override the speaker channel map
> from UCM.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/4] ALSA: pcm: Add snd_pcm_add_named_chmap_ctls() for custom control names
      https://git.kernel.org/broonie/sound/c/0aeaa0e4ac7c
[2/4] ALSA: pcm: Report writable chmap controls as variable
      https://git.kernel.org/broonie/sound/c/55ecbd44d065
[3/4] ASoC: qcom: common: Add SNDRV channel map to Q6 slot helper
      https://git.kernel.org/broonie/sound/c/e5eb096713fc
[4/4] ASoC: qcom: x1e80100: Allow userspace WSA RX chmap override
      https://git.kernel.org/broonie/sound/c/bf868d9dc8a1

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

