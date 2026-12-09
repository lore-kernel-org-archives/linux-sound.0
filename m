Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858477;
	b=BS1iUubn4hR3I5UHta23z2yFz8KkNCPPKXVZGVfFHi/PI2fL3JMCwj4BeH7S/Bcyt4YD
	 9BPYvmPw5ZKp5i9sRQeC1W3yebZX77+lyM2hUYyDq8FNe1LOCEhlLiF+/D5kTwgEmbpfB
	 vUOkWtffWVYTllbb2GICK6r7h1liZnYCY5lImESxlo9yoowm7kSQwKi4f8g8KaCZXGfZQ
	 AV6A9HW8TxiE9N0CxGQ0+fTmHze7ZFqbPAqrXyY5sAQGaEXFQ+hdRTuM2ZG61XjMRMjCM
	 8RsmiV5dJyR0FavME2Cnuoi12ahgZTxB/yhYXh6R28IFCY9IGIZlLUOQq5q03fpuHkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858477;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7Ryx1NcT/g9DnvECcBMG3n/IWM0Ddji7RosAvX0wJiI=;
	b=TAIEBcQT9fPk8mYXmrnmnRtxvpMNoBmtFF8nxz+gDfSy+xoh+gqiWcWOALrti3VBXusX
	 sFMpWQ/nV3tem4gFv/eFbm2i/45de0BAzOItPMSL+DKEMJh3qDsr/7JSYeuRJ4PNZjT/i
	 4OYbycHjML1E549557Ln4E05Pnsa3Ugl4sPcI62HtSc3mt5QXiTLKTxmM/D2ol3rdUwH2
	 Ns7iXHRa4sAIqK/svNOXfuP6TGLsnU3nftX4PdVn6aO7+asX7NoWTMUjQikeY8KV1/aN3
	 zhThJkYs4nx+Ugg8mtV+eyVWdPrYgvL+xGoZ75eIJkZQ0fI0dRPnEZ3c2QDCPgYTvXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWXCn512;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378CD606A31D;
	Wed,  9 Dec 2026 23:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWXCn512
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC8471F00A10;
	Wed,  9 Dec 2026 23:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858476;
	bh=7Ryx1NcT/g9DnvECcBMG3n/IWM0Ddji7RosAvX0wJiI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=mWXCn512y0jhUY6jvEFMw9lT38pdyt+plzc1G5+8bogH0RJT0L47A/DiRPHaQ0gie
	 6LC1IxVLlmBxrCInx2gpK1I0db/qe2WuJdFF8PUc49e1dcXfivedQzj3dbtEJQDAgb
	 xZ917jVYBcy7WIAgAvVJmT5wNEVDemXs/kQqygpumC/X1xdiABHOq5AoFjlRbJ5Swx
	 fS365Nd0AB2AJAJWznwXl76k291XH/N45xtl9W1GgoHmgeR1pPhWf98p8rFs3ZIUom
	 utw6MBJ7usVv4+y17LSHuYZr+pbj4qmF+Kl+de7EIZJLxDwF2nCAfZgi80qMQQhpA3
	 TYTn/pw2l+DxQ==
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
Subject: Re: [PATCH v5 14/24] ASoC: qcom: audioreach: send cached R0/T0 to
 the VI module in normal mode
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 alsa-devel@alsa-project.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
In-Reply-To: <20261204113101.1141644-15-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261204113101.1141644-15-srinivas.kandagatla@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 23:21:10 +0000
Message-Id: <179685847050.65207.10583613060984720896.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1427; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Ec9JftZYdENkyq/JubrO/fbGoV/fXqKoBpXpEAn0S5M=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlH6XfZJtVIpvFb2irq8i2+MKz7P7TVRP4VdqOqji/U
 tm09RpLRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACYSJMzwz9TZav6lo4Zu/0/Y
 aef+n7jWeE7hq/O1rjynrAIt3zoHXmdkmG3X9UA99+RBo9et3RM80vcIxV7rOJ0z4Y8ep0qw9d1
 0BgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> In normal mode the VI module needs each speaker's calibrated resistance
> and temperature, otherwise thermal protection has no reference.
> 
> Send the stored values with PARAM_ID_SP_TH_VI_R0T0_CFG in normal mode
> and store the result of each successful calibration. Values written
> from userspace are range checked, and a graph whose speaker count does
> not match the stored set is refused instead of being partly configured.

> +
>  static void *__audioreach_alloc_pkt(int payload_size, uint32_t opcode, uint32_t token,
>  				    uint32_t src_port, uint32_t dest_port, bool has_cmd_hdr)
>  {
> @@ -1475,37 +1493,20 @@ u32 audioreach_get_sp_operation_mode(void)
>  static void audioreach_sp_cal_watchdog_fn(struct work_struct *work);
>  static DECLARE_DELAYED_WORK(sp_cal_watchdog, audioreach_sp_cal_watchdog_fn);
>  
> -static void audioreach_sp_disarm_vi(void)
> -{
> -	guard(mutex)(&sp_vi_r0_lock);
> -	sp_vi_r0.armed = false;
> -}

Here we delete a function...

>  		rc = audioreach_register_events(graph, module);
> -		if (rc)
> +		if (rc) {
> +			audioreach_sp_finish_calibration();
> +			audioreach_sp_disarm_vi();

...we add a call for which will break the build (it gets fixed later).
There are extensive Sashiko findings for this series, many of which look
valid but I'm a bit overwhelmed trying to triage them all, please take
a look.

-- 
Mark Brown <broonie@kernel.org>
