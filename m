Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.56.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209583;
	b=afIjsXT/1GLSpmsWWwXUhNIVoy982PsiX+JE07qeQw5kY8hwyeQdVOK5+pnY/cK/WaV6
	 GmNWWSAo9Eirvtl9riSQnFsmz66eZveYKZSA5jmADINWT/KASBAPRl7H5WsZFsGsNC1tK
	 xC42n5Xy/YoOAUTvu2Sd4U4tjxZXeRPj6dwkR2pHv0JqNvJ807FO5w++qY5SZuBtPLYgb
	 Mm1R8tA2T1pfaD1aFctmwL/VsVyZhFUCN04qbrFYf7Pf5Kvork3Yp1kUebYl/ft2iA7hz
	 /qdNLOCXc2B+JLiSB3UybswSie8si0uFX2D5DCSkylYqRjmxiizWN8vKrULLm09R1lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209583;
	h=DMARC-Filter:Received:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w1KrLuUYfuAdJu03uJVlsv4u9MHL+pA4CP5hFIjZsuE=;
	b=f/Vx0Odk4Us0cQcrYWpFP1TIvQq0ulpIRwYfx+wVwvtZBvgrqAsEvRv9Q1/u4J/tfats
	 cO/fJvNX3Nm8UIFpM9bsTg3IjUOAHcjncN9/4ot+83YIgs/+6c2thH/ELm2H92+OZDy36
	 vJ4yfFnMQrwYR0am3mKGr4DMEsrpkRt1Cy33CU7jJrS3qD1e2JLenX2Y2vpb/O7xkGw00
	 bg9ojBYH3dYl+xCaAG+hLeMCSHbUp+upuZiv5vv5TvymyZJ2rjHHjMC8M+I8GUpo7vQyF
	 1U43u/wElvQcibPnsA48i9dFyPANc9U7Wdh5192VTTkaq3iwx2IhAW4ayasUjnZ8KXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideco.ru;
	spf=pass smtp.mailfrom=ideco.ru;
	dkim=pass header.d=ideco.ru header.i=@ideco.ru header.a=rsa-sha256 header.s=ics header.b=X16aACD6;
	arc=none smtp.remote-ip=51.250.56.165
Received: from smtp.ideco.ru (smtp.ideco.ru [51.250.56.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1835606A31A;
	Wed,  2 Dec 2026 11:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1835606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ideco.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideco.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ideco.ru header.i=@ideco.ru header.a=rsa-sha256 header.s=ics header.b=X16aACD6
Received: from [169.254.254.254] (localhost [127.0.0.1])
	by smtp.ideco.ru (Postfix) with ESMTP id 9D54A2023775;
	Wed, 02 Dec 2026 16:06:18 +0500 (+05)
Received: from laptop-ak.in.ideco.ru (unknown [46.36.23.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp.ideco.ru (Postfix) with ESMTPSA id 63FFC2021682;
	Wed, 02 Dec 2026 16:01:35 +0500 (+05)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.ideco.ru 63FFC2021682
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ideco.ru; s=ics;
	t=1796209296; bh=w1KrLuUYfuAdJu03uJVlsv4u9MHL+pA4CP5hFIjZsuE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X16aACD6EADTVG8maGynV7PfhMXnfwz22ac28fBvHBNpU5EUxyQsPYzjW8cF6MmTC
	 z1y4eJGlEos05ne0uGd8zGNc9ZcD1MwerBzQB4GP5XGLnQ/FzbWC120nItrrevlxvg
	 oAFjJFpxRQmtJRYKWgiDZbdEX5vK2hKMhx5kQPTvfLESPr7Guzqu1028x2lMfAKAg0
	 /+XYvOFIo+HnWoK5Q50JRjYa8n+BKzHvWz6M9HYcCv8/NVdCEjGy78PcBDQvn1DHZ6
	 8mFOM5C8WvbjT0OxW7LZzHm5ZtN5GjSX0/sxy+aEGT2uoOOLF+N8eo/o1jawsMFm/1
	 3pfwhGQk160iQ==
From: Andrey Karelin <a.karelin@ideco.ru>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: Re: [PATCH RESEND 0/2] ASoC: codecs: propagate sdw_write() errors from bus_config callbacks
Date: Wed,  2 Dec 2026 16:00:40 +0500
Message-ID: <20261202110047.145814-1-a.karelin@ideco.ru>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118114521.203207-1-a.karelin@ideco.ru>
References: <20261118114521.203207-1-a.karelin@ideco.ru>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Srinivas,

Gentle ping on this series. It was first posted on 16 Oct and resent
unchanged on 18 Nov; there have been no comments so far.

The change is small: wsa881x_bus_config() and wcd_bus_config() return
the result of sdw_write() instead of always returning 0, as the other
SoundWire codec drivers already do. Both patches still apply to
broonie/sound for-7.5, including on top of "ASoC: codecs: wcd-common:
bound interrupt status retries".

Could you take a look and let me know if you have any concerns, or ack
the series if it looks fine to you?

Thanks,
Andrey

