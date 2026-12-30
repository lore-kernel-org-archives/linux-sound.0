Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627016;
	b=t6sq0EQZhEEdPSN/P3X+nXEgZx1uHGElJgzKEI+jj6n9nKHmrvL8q+b6DD3ZU0sVV/eJ
	 rxo5cmvxskeWmaryeMbI+/oYfGpEmOHP3VVxfpQhw3SfM0nmgnnDfz5kTCR+yVt95BZc7
	 J/xtoQfAgSagAgKS3oxq6EWn4hqnkPTBsFtY2QsdR7p+uKV7Xj9/PZObIc95hS5CWXqS2
	 SNAbCe7K8t0KzeKr1kkv9rcUsTQpz9N2anXVTg0Q8SiPpWcwrUTRhtzuo0eNVcFbfBBpq
	 bcBNAx6LeyAzjLTPq7qtZuE2WevgjLLZGjS76OTC7p8cbsCM5JBVLfw0ATRVaw9jUyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627016;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Q+PmxoZ6vltvo24mfByAl3ay784A6nhO0FHZRz9g0rs=;
	b=uRv//GrYS72VIJegCwXdqzqUk82K8uMMz+PWS2F50ipaWQExMazukSSjrdeu7chq1DN7
	 dnVdaUlrr7dK8IGC/tgUZZ2nDWoZnuRz1f3jJaU1jrEbrupJBekixPSZreG2oVsE4jpi2
	 rd+U+3X0kQ4/6ksFK0AiIXo9SYorl85P6i9jNnnBWefBZiPPNd0OhKXnN+OAST8hdUApi
	 d74z0JO85RcrE2x3rZCVd55ChzcnjeeVqDo6XlZ9DJtJJLR1dPAWrAr8lGWB1PEDfK45B
	 fYeHMRsh7nM61llgT5NHjkXRZxZlKhX2mqlUtXe9zl6BBtSHoN/SUkG/UfexpfG+WnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvBaKEA+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7ED606A31F;
	Wed, 30 Dec 2026 10:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvBaKEA+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03CEE1F000D9;
	Wed, 30 Dec 2026 10:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798627016;
	bh=Q+PmxoZ6vltvo24mfByAl3ay784A6nhO0FHZRz9g0rs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CvBaKEA+xJN+3a40DL56VWk62nb7s+W4QNldwJ8jROgebpmoFhYffNVgqkPl2Resn
	 YtUUZ8DzAMCPJMLf3vJHZLciIN5l7SjDxnMaG0fyc8oB6bw4QxzCFSW9cmACU5BDqu
	 eOfh3v8J1fnD13RpTWcvWmSSjQZRjx0/SQtYzrvJQRrMMmpqtDsegU0iphhOD9Bspk
	 OvyA9/309voN/FqIVHjeue3d0c/YfDjv+GXanLkSETSNcwNxSuT1KuhClD2uMhcpOt
	 OfM1ol/QY4Lwc6Jr9kpocdiXTidC5sfPguOeR2tg6AdoIrD6ykZ/hF5RfI+Mk02bAK
	 wrmzpZxLKbxkQ==
Date: Wed, 30 Dec 2026 11:36:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Carlo Caione <ccaione@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jiebing Chen <jiebing.chen@amlogic.com>, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH 2/4] ASoC: meson: axg-toddr: Add S7 support
Message-ID: <20261230-prodigious-controversial-nightingale-f30c06@quoll>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
 <20261229-upstream-s7-audio-asoc-v1-2-b92dba53f52e@baylibre.com>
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
Content-Disposition: inline
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-2-b92dba53f52e@baylibre.com>

On Tue, Dec 29, 2026 at 12:46:50PM +0100, Carlo Caione wrote:
>  static const struct of_device_id axg_toddr_of_match[] = {
>  	{
>  		.compatible = "amlogic,axg-toddr",
> @@ -335,6 +388,9 @@ static const struct of_device_id axg_toddr_of_match[] = {
>  	}, {
>  		.compatible = "amlogic,sm1-toddr",
>  		.data = &sm1_toddr_match_data,
> +	}, {
> +		.compatible = "amlogic,s7-toddr",
> +		.data = &s7_toddr_match_data,

Entries look ordered by compatible, so don't just stuff things to the
end.

Best regards,
Krzysztof

