Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008353;
	b=pphs7OcblRelvK9JxHL+biWRy5sKE56wqWNajKfUE1ZrqFHpFJnitUqkwe801C4AHfrR
	 cF8ejU7l03aWSWa/+45VZkJk4XsQe9/p2TvARw5ypsYWoYlQ0xmIxiw9VZ9O9mIIMNqH+
	 6xBKvzVVCP8TaqDD/Mj1Fpoac0M4gib29AXVAdyezaJzX4tO7ts6QtrMtBaJb8X13PZ8i
	 g+bIF2R1V8LlUvRH5iTu2yMNVCfbci5zKdPoFzJnk3rh5iT3bPsGA87M1aZETmGppRnsN
	 iysBreASr+XP1LLCvULtyXl8TARX5hQ7rEyl16Gnnzqp1nydoNNd1N69r26kLoMxIGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008353;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=bGCfwWAvxBkMSA2zFzdD8viu7AJltKJ1uZf6dO7s7nQ=;
	b=MtIVCTuX5r1aFURtpqEnINPMxduujyrY4bWwYKAplUSlsQxsQDNoyEE/bp+g8n0X54u2
	 zk5TSKrWySASyk3i663CtmstMfxZEBfk7OwK0Q7G9jDZY40EAI29kYCu6NccmwlC+rO0h
	 qUrlFOg+RuQemKWvgire6vx0BY87osdZhVUSVmSRzri4ZrRD9IH+8Hz65RhtE8xP1WdgR
	 phtYEFabSwsNhmA6Ag9wUJ3VeDdL/gawdkLitiu6bSr3tjA8qh448jGLwma+nE70MPylS
	 wF70MxJzGcnBnJdkZfe5wkZpalcGJHKEdZ0Dke5aim6ZRd4xbN/0y9WC1Kgoiv+yYig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dawidwrobel.com;
	spf=pass smtp.mailfrom=dawidwrobel.com;
	dkim=pass header.d=dawidwrobel.com header.i=@dawidwrobel.com header.a=rsa-sha256 header.s=protonmail2 header.b=Lnkhs6yM;
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C67606A32D;
	Fri, 11 Dec 2026 16:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C67606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dawidwrobel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dawidwrobel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dawidwrobel.com header.i=@dawidwrobel.com header.a=rsa-sha256 header.s=protonmail2 header.b=Lnkhs6yM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dawidwrobel.com;
	s=protonmail2; t=1797008341; x=1797267541;
	bh=bGCfwWAvxBkMSA2zFzdD8viu7AJltKJ1uZf6dO7s7nQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Lnkhs6yMOsN2HbWdjo51mbPtLUHmqi9sKt136Vm0o88Z0oP6wrpLP3oy1kbfyR+W7
	 55B9Fy4cxz3ohAenQwIlbLa289nEpkLXIFi6fbRGA1M/EaZZ9pqr9kx4sS6Usnk/yi
	 5H5dd6loKYUGv4ambxkvWfeQIKc0kUUyBDb94hcOLULEGDpBgaJIp/8Pqvuv3HkQLM
	 xpbOlxVzM0d4aDJzULbbjShPzIgb1ym4M/llK9RZYpGREyY9JaCe/K+IARRqBg5OtI
	 lXbSxXfREAz8IEASTwTrwjMfp8aK+xelFWdXXpKuumgAWxFDRIFNpULHjVEXEIw1Zq
	 dzlMVGEclIxLg==
Date: Fri, 11 Dec 2026 16:58:55 +0000
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>, Mark Brown <broonie@kernel.org>
From: Dawid Wrobel <me@dawidwrobel.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, alsa-devel@alsa-project.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: Re: [PATCH v5 16/24] ASoC: qcom: audioreach: add speaker protection mixer controls
Message-ID: <79979f99-077b-4be8-9dbb-e14cbec5e725@dawidwrobel.com>
In-Reply-To: <20261204113101.1141644-17-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com> <20261204113101.1141644-17-srinivas.kandagatla@oss.qualcomm.com>
Feedback-ID: 173987960:user:proton
X-Pm-Message-ID: f64fe23209ebf22a8d3f2c5a87336b8413f0088f
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 4.12.2026 12:30, Srinivas Kandagatla wrote:

> +/*
> + * "Speaker Protection Operation Mode" is read-only status. Enter
> + * Calibration via the "Speaker Protection Calibrate" trigger instead,
> + * so a stale alsactl state file cannot flip the DSP into Calibration
> + * and nothing can leave the system stuck there.
> + */
> +static int audioreach_put_sp_op_mode(struct snd_kcontrol *kcontrol,
> +=09=09=09=09     struct snd_ctl_elem_value *ucontrol)
> +{
> +=09return -EACCES;
> +}
(...)
> +static int audioreach_get_sp_r0t0(struct snd_kcontrol *kcontrol,
> +=09=09=09=09  struct snd_ctl_elem_value *ucontrol)
> +{
> +=09audioreach_get_sp_vi_r0t0(ucontrol->value.integer.value,
> +=09=09=09=09  AR_SP_R0T0_CTL_COUNT);
> +
> +=09return 0;
> +}

Cirrus in their cs35l56 calibration control code also that it should
also prevent restoring stale data from asound.state, i.e. for the same
reason you made audioreach_put_sp_op_mode read-only, so=C2=A0their
CAL_DATA=C2=A0getter returns zeros and the real values are exposed through =
a
separate read-only CAL_DATA_RB control (32172cf3cb54 ("ASoC: cs35l56:
Allow restoring factory calibration through ALSA control")).

Doesn't this also affect you here?

--=20
Regards,
Dawid Wrobel

