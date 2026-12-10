Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928275;
	b=Wd3rOYMBSLosMFai5/MsQBeKpUENPgCMFe9d3R2CgF2AHyvP1zhpet5gmQhb19Cw+o3e
	 9HV+CHywwfyHhnYpj7pwAOhZaUG8amGR17yg5oIK3PW39PTcN2hMCCJ9nw/DV0oVvbvSL
	 fm+0Q4kdxJ3IxyR97XcOE2hGg2qRC1AqirDS8vWhqSyIKcJtwJnqCksoKNX3bskTy8R6K
	 GJv/o8dTMegMBpGPvJuFDxPnk4LLoaslhQM7AacMd0u1TbWSd3LevxjtS6C1vKFqgDwdT
	 qptxyr+cruvRtsi/QPhhSPao0f/+fKukWvVHsvCUZBmeeJJS+6DIToWfBT348M2H0ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928275;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WiWxSw8q1YGlm/Knl1dEhQ4Mzl1CXKt0sPSDRaJNgJk=;
	b=KC69tGDyO9k/XENiePseSxNld+D0yDhM63Ae9jzJbFuEKpE6sGtLT5D//lg0UJsnsaPZ
	 Inq7NffPkXoLGJu4qxd5a+fZB53VxDiqtUsdxaP9gFztTyiRTTBckrrjpUmMdGNtermpZ
	 OZgFL6ZmjgPP9IcuA0QHJ169CvmDruY4FgFa7B95f3XvyU0svA4kWw5L14ZOaq1bC2wHe
	 Q8diRqQ58unXi8Ysg8TLJfJrHD6Xn2X74aO1iwMMcZVWeTUVoe4RLOaR0+46xA8UiUpL8
	 dX3evJrHFyaOM/TywuIbE5Bm4UiWdIHvYhq3pKrR5TYgPC2Z59EWkCaE89Xjv/Rcsqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeUpeJ9X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704AF606A31A;
	Thu, 10 Dec 2026 18:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeUpeJ9X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 368A11F0092B;
	Thu, 10 Dec 2026 18:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928275;
	bh=WiWxSw8q1YGlm/Knl1dEhQ4Mzl1CXKt0sPSDRaJNgJk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=BeUpeJ9X5/GLs6PjYnn9eQOVPcpwL+gLtpqgps4pHrej6r4VHTV57X3t8d/lT2IwX
	 zWce9u6w9gFJsZ5xO+j/rk+bHmQ1c1BOVYzLYN9G0p/6hGoBlWlmZ9O6jbDyLp0/aP
	 KKuipMk33svbKnIt5kgHAf3utwHZuiIbmIJArfybF1P76nwBU8wlzhLJ1sGWJQqlpH
	 IZIJJNjuCa/2LCYIi+xo6BKGhNeheMPVUn2A4qjN54vSGbt8+ZEa2A9qkS4dMqn26e
	 WMV+pxtd5nP1f6zeRiKsnRlZs3in58RfQStvntF6C2xPCQ6eVBU19yIndvONhl6fNI
	 rt+etVZ8GTLyw==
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
Subject: Re: [PATCH 2/2] ASoC: sdw_utils: cs42l43: Limit headphone volume
 on ASUS UX5406AA
From: Mark Brown <broonie@kernel.org>
To: Maciej Strozek <mstrozek@opensource.cirrus.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Johan Hovold <johan+linaro@kernel.org>, patches@opensource.cirrus.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210142820.1907103-3-mstrozek@opensource.cirrus.com>
References: <20261210142820.1907103-1-mstrozek@opensource.cirrus.com>
 <20261210142820.1907103-3-mstrozek@opensource.cirrus.com>
Date: Thu, 10 Dec 2026 18:44:30 +0000
Message-Id: <179692827016.176092.1905669436725775735.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=810; i=broonie@kernel.org;
 h=from:subject:message-id; bh=6I8OXdDokW7KWydkhnju47QHbcU87LMdeAUJF16JciQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlPvPLb9Lv8s2125jNfE192oo5p7JU07arWs2PUXdQW
 /px+er6jlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzEv4HhfzljgPNVx9lZS659
 Mr/AuH/ZVEG3m18uLt+4nnW37HNdjsmMDOtLGk7HTOo3fuJdcm21QpXNKpe8/zxl054m52p86sh
 uYwYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Loud playback on the Zenbook S14 UX5406AA can trigger false button
> interrupts with an OMTP headset. Limit the CS42L43 headphone digital
> volume to -2.5 dB for that laptop only, which is the highest setting
> that produced no spurious fake button interrupts on a test unit.

>  
> +	if (!snd_soc_card_get_pci_ssid(card, &vendor, &device) &&
> +	    vendor == PCI_VENDOR_ID_ASUSTEK && device == 0x1464) {
> +		ret = snd_soc_limit_volume(card, "cs42l43 Headphone Digital Volume",
> +					   CS42L43_HP_VOLUME_MINUS_2P5DB);
> +		if (ret < 0)
> +			return dev_err_probe(card->dev, ret, "Failed to limit headphone volume\n");
> +	}
> +

This feels like it should be looking a value in a table, I can't imagine
this is the only system that needs a limit.

-- 
Mark Brown <broonie@kernel.org>
