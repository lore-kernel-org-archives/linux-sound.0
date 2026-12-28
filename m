Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470417;
	b=G4s6ldy6NXcuHB0fPzU+yrx0nh3htd1I4pnlsSfciOiPy/56PN3emo4/hSzprcBNcvHi
	 OBcG4mqmK5kHGJMfKOxxWAcXVx8QjirsUJJ22XUid0qtgubjjiKbrqzYNKYZdsOBGupXr
	 tRC885HWq0M2PZZqfKqzKu7uA8Gy+msBoArx0yBjUGEpYeuaA3zaTOgxziYbJefSFqwiz
	 gv5N7EctSZAy6ZtXy/GRYJhbiTf8pTk6TagBj81iWf3DjijTZ2etvevkFYFfCSwgc9Pfc
	 btn7i7OSDQwem1YopvLr5irn2gUCcWl+h9ntXwllMnXHkk6G2j2+lzpt/1CmEGMmpkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470417;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LkGUUn+irJ6CPWLgG4LHK4e0zgleUzjifDOOf3uNOnc=;
	b=YJEylAVhw25d3YUEzGlsfkxJHtBoKpjb/HYYuf3qIt86pnUwEvIIMZxnyNudDujzusWf
	 9Vht7FLEHyx3alNouyOVXhPg7D4pQdIHlEcpzTV3PBDitXRqgtYQDwR1qUS8UBiLCu7Dc
	 BONEUbAnLElDyqt85SU5Jo/KvRcis/WF17BcFfWYhj833xSEcBUfR6j9pF6tmi2/AjUez
	 TE1/SnQe9uKXpE220qQbXQ2IjZowQmMg+lV7vBYLbGTGTIaPLXnJw1MBJ/uIQKufCHL31
	 9AtTtodDr+ThMtbjhLr+OfuydmQoHE0bPzerGvxGAy64Ot+2Bwc0ENGs3uuXzx8mq+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bCT1CYi/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F67606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 15:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCT1CYi/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99A651F000D9;
	Mon, 28 Dec 2026 15:06:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470416;
	bh=LkGUUn+irJ6CPWLgG4LHK4e0zgleUzjifDOOf3uNOnc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bCT1CYi/ngDmGv36cExZxd3yxr15LbF2oFIUE+7Gc09H7lLb1EhRNc1r6CeHTS2fV
	 dw15JFDeWhR4kz75SggRUAi3MlwBjEe3ArHgYPTsPvRRlG2XKOx7/G7RII5v942ifN
	 nYNwOhSOwRH936K7KqY6JokraArakjA3Fn6cvxIxVx1fOcpsZoTfKbXCHwm9VtDYrf
	 orp5+c9LqM+9vb0I9nbiV2s+Qg1Q2P1CQU72jI/Zbis4A48w9lRM7f8jvw4e0fn0Ji
	 +xj2N2rXIzDpBnO/tLXDsziinw6pky72bAIp/cCyTkXnoA0LJrooizYXzytot7/JMN
	 8ruYnky3nk4dA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 7F7A442AF800;
	Mon, 28 Dec 2026 15:06:42 +0000 (GMT)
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
Subject: Re: [PATCH v3] ASoC: amd: acp: add DMIC capture switch for Renoir
From: Mark Brown <broonie@kernel.org>
To: =?utf-8?q?Bahad=C4=B1r_Hamza_=C3=96zt=C3=BCrk?= <bahadirhamza2@gmail.com>
Cc: broonie@kernel.org, lgirdwood@gmail.com, Vijendar.Mukunda@amd.com, 
 venkataprasad.potturu@amd.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org
In-Reply-To: <20261226130734.22061-1-bahadirhamza2@gmail.com>
References: <20261226130734.22061-1-bahadirhamza2@gmail.com>
Date: Mon, 28 Dec 2026 15:06:40 +0000
Message-Id: <179847040056.962067.10415928107312176334.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1581; i=broonie@kernel.org;
 h=from:subject:message-id; bh=lB7EstJFDdk7D592v2WF+z82QzUH5UHxNv/lSxq9wmA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNqpmSLCY8USi/cWixjBFX6Pf7gr+/hpZvv9bq3Bp+9
 6qfh2ZHRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACZScZfhf8JjTqaEO0JNX6s4
 NizdaynsbMvTKXF6lgG7mWdH9pOnMxkZ7iUEar04ONVDUS5l24eb8wVdzO7tUpyt/vL0y7Lu+Xy
 F7AA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> On Renoir machines using the ACP PDM microphone, e.g. Huawei MateBook
> D15 AMD with the acp3x-es83xx machine driver, the internal digital
> microphone has no capture switch. User space can only mute it in
> software, so the mic mute LED (platform::micmute from huawei-wmi)
> cannot follow the mute state.

> +static void acp_dmic_mute_update(struct acp_chip_info *pdata,
> +				 struct snd_pcm_runtime *runtime,
> +				 struct acp_stream *stream, u64 total,
> +				 u32 buffersize)
> +{
> +	bool mute = READ_ONCE(pdata->dmic_mute);
> +	u64 from = stream->dmic_last_pos;
> +	u64 to = total;
> +	u64 settled;
> +
> +	stream->dmic_last_pos = total;
> +	acp_dmic_update_gate(pdata, mute);
> +
> +	/* The byte count started again from zero, e.g. after a pause */
> +	if (total < from) {
> +		if (mute || stream->dmic_clearing)
> +			acp_dmic_clear_old_lap(runtime, from);
> +		from = 0;
> +		stream->dmic_open_pos = U64_MAX;
> +	}

What if the new count is not below the old one?  PAUSE_PUSH doesn't read
the position, it just leaves whatever it had before.  This should
probably track with when acp_dmic_dai_trigger() actually restarts
things.

> +/*
> + * Not documented: with this bit set the PDM data input is gated and the
> + * decimator outputs a constant value instead of microphone data.
> + */
> +#define PDM_MISC_DATA_GATE      BIT(5)

It'd be good to get some confirmation of what this actually does, or at
least confirmation it works on more hardware.  We have AMD people on the
thread...

-- 
Mark Brown <broonie@kernel.org>
