Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641847;
	b=hl+01uMNLVZPtjVcMhFPKjwiJbI6yUjNI/U6D2ob4rLC/YfqKKHdw4xZ7ExhFBGYOxKl
	 ls30CbGXK6D1R8t9vMsS5H7mtyA/2ZAuCKLCTXPP62nMdWYyz+W9mdH/v4iL3L6iTl8d3
	 K9A/QlldRK6UQ8nsR8E0uLnTbbhXjO4Sg+YiV6z+vh5MuZiO9MfO4su7yM5GITRfhw5KG
	 EtcrnsAZtFzk6EteLUTTvcLDBpgfsFFYQBhZGneKNsIc+AH9fGHRlVA/7axfLIr5B6sHA
	 awCIT1sIIOOddrjO/L27CcvgakvPUTVYyWFzvk8U7dNYoIdmzKI0uSUoout2yN6ZCqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641847;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=x+ODTFs1BtySbg0wG8ra3ofPboT6cvJn5sxhAnIedI8=;
	b=LY7emR8SZJEZd7vvPAhhM0KpSdpN93N+DZ6oW3MABLEKSWIZx6OCZSf9ku+jLZwlw9vB
	 ZDfUjFPhitiD4pT0HKQOJL24K9+dUiBrDxdnF/zWsExWtfvc2B8ZyiJDfJvMInIfwTMOs
	 WQE7HLWlEt1t9302x/qfAx/lNBNavXRc+/9+svYYw1rbc8u7Vf/z2zBtqxRP0J/tPJUm3
	 Ca3KCzyKBiwXCNuzgh2pgb4L9tkfnqd1z6nI0t5hYcVNYJIq5tkRWpr+dD/wRxOOPpzC9
	 kteHx243a2ED+G9ILBnKKzVVITEWPn4w3495QL/pf/1gBFfyMxdN4jAnxxwpEwtPtWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kejfFcvS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C02606A31D;
	Mon,  7 Dec 2026 11:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kejfFcvS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC6341F0093B;
	Mon,  7 Dec 2026 11:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641847;
	bh=x+ODTFs1BtySbg0wG8ra3ofPboT6cvJn5sxhAnIedI8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kejfFcvSXdZZAvCmNsXwjwl7IVrzgDg+TokR+aTwjJ6jHi8cUhy91U52HClIbsLH1
	 GQuGGj/0JqpW6Bhvjy/IZU3bxC4tWaZkoVTzGkGPHChtL6imstX6nXEaukjTMlQVnO
	 f6po087uUnhHrXf1H1H6gPK1R9Uv3+gS1HMFY+zkD4wWgRmdWzvyQe/KsuFiXdRTiy
	 tyxoxvf3t2s3Ei+7OAZ+ayjg3n/mXYqAFXFo6uQYTlswKsya6d+EQpSBUY8ciSM1Kz
	 5j/2KWx+SDSwxdS+BELprtSCW7E9IKGLLnHf0fJ+pdx1qXQbKqRC/R/TSFW3Qi7YKb
	 +19C6vzQbRqFg==
From: Mark Brown <broonie@kernel.org>
To: Oder Chiou <oder_chiou@realtek.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Yaohan Li <shunsheng1218@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204042125.412564-1-shunsheng1218@gmail.com>
References: <20261204042125.412564-1-shunsheng1218@gmail.com>
Subject: Re: [PATCH v2] ASoC: rt5645: stop jack detection on component
 remove
Message-Id: <179639694281.164407.11705533739882752544.b4-ty@b4>
Date: Fri, 04 Dec 2026 15:09:02 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1121; i=broonie@kernel.org;
 h=from:subject:message-id; bh=cxlmnkJCYRmW8vF/H8w4bukWkFf1qQVjW2lHA+DuNPc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFppjMuOaqrR1h5WVZ/83Qxnmq5CGb0sA/snkT+sT/P
 mh7/6iio5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABPZUMHwV2qG49njRhoGy2L8
 e1Z9+vQotnBadbVUZuguBp1lz0+em8Lwh/NDd8Sb9tkb75QnnNV8ve2WsX5i1SrGJyYptyv/W/1
 u4wAA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 04 Dec 2026 12:21:25 +0800, Yaohan Li wrote:
> ASoC: rt5645: stop jack detection on component remove

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rt5645: stop jack detection on component remove
      https://git.kernel.org/broonie/sound/c/a6bd22907361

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

