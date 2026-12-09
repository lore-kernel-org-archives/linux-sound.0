Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817855;
	b=AeUpBHEcdUa51N2nrhr7tpMnsFW7hTGw4J3lvnUgDBhe8uS9K42S9Dq6cpHZBqkeKZka
	 hj33nrS0weO6df7pY/0lu+n7CO+xHBI9uAU1o8OtnHzzIhp5A/qkn5CjyuUiN24+KP9He
	 j2CvXE2XNnv6rvTGmeN/JcI0FqfwKmujAWrZeKJwLfRfsGSoaTze18B9uZkuj/+EQxdT3
	 7sZGuKCLbOEgw1gVQ/tVCjYk6Gcd5HKnzwdkJARXUd4pUwxHhzXPFId5l+P6nKiIiydAs
	 dHY8k6mR6eVksiWDNPPuCMPxtZv/gOLpOw/TkEIvkWUkHM2qFSoguR96Jcsyyj4HfBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817855;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ULcMKRYA5ENj0+hEbhUjL8Koou8d11TNftrEpKiZcQM=;
	b=vqWRgrKCjxexYH7owr5bWBz8v1N8GONmqqYVkVP39cCWIUsEryJun/ndmzcPXmOIWyPE
	 +uUT86ZsRCQYWAaL1qSqTZcUyzrkB88pyql0ULL+keak9Xg9ZMTNAAygPwgc3IHSExoGZ
	 NCE71RbXQXEyNH4W4Zq+d3wAa2h6zig/kJllvlYzaQjN0OiCMnkejR1yS00EFzO5AvwhS
	 3ZIN30TcOxHW5RfnrGvXncSjw9n/Hzsm15LxdZAO8XXt+OmOSF+rkWVS1jhQh3Q/pwrGa
	 khmvlI8RZ7IofpQQ1G8AxMq3PgsADiz2Xu3PKvnBsfTZBY07I/1BoCS33IX4z/NRQkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPqrZcbz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F74B606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 12:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPqrZcbz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 004B81F0092B;
	Wed,  9 Dec 2026 12:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817855;
	bh=ULcMKRYA5ENj0+hEbhUjL8Koou8d11TNftrEpKiZcQM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MPqrZcbz/kErX8JFj3aBHOOFbCDtgff2EPvGi3F0HozT1nRH2X5oqSrYDKGo4H3kJ
	 W3C3cVS5K8v/k7Ki9maxUD71mnoJ+9bVjzW2vH251Z6AwrOTaZnyUu95g4j8dsOcGd
	 AQ9OUwjGYNWNB7v7/IGSVgtg3nrZn+4buLSHqCy6fk4wa+fE64YGPnPXNXz8JU/hal
	 rDRz1w9OdSD0y3UCRB+VvtLNOAC6B/X6gfRbcZHXZEgC1cChwR4G0TgCGbjneVyyj1
	 hzrwhvSSuJgEADQLKP9H1qr6Gq31MlYcLEMqHrA5tYMVXfWcozY6kLuK9lG0EIk+Mc
	 s+EiPChJiT7mQ==
Message-ID: <f438a665-435d-4da4-b4c8-4981ea991522@kernel.org>
Date: Wed, 9 Dec 2026 13:04:10 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: Intel: sof_es8336: Fix missing GPIO mapping
 terminator
To: Sungwoo Kim <iam@sung-woo.kim>,
 Cezary Rojewski <cezary.rojewski@intel.com>,
 Liam Girdwood <liam.r.girdwood@linux.intel.com>,
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Kai Vehmanen <kai.vehmanen@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Dave Tian <daveti@purdue.edu>, linux-sound@vger.kernel.org
References: <20261208222517.2989727-2-iam@sung-woo.kim>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261208222517.2989727-2-iam@sung-woo.kim>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 8-Dec-26 23:25, Sungwoo Kim wrote:
> The acpi_speakers_enable_gpio1[] array lacks a terminating empty
> entry, which can result in an out-of-bounds read when traversing
> the array.
> 
> Add the missing terminating entry.
> 
> Fixes: 6e1ff1459e00 ("ASoC: Intel: sof_es8336: support a separate gpio to control headphone")
> Signed-off-by: Sungwoo Kim <iam@sung-woo.kim>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans


> ---
>  sound/soc/intel/boards/sof_es8336.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/sound/soc/intel/boards/sof_es8336.c b/sound/soc/intel/boards/sof_es8336.c
> index d86e4aa940ec..a20f3a4b7596 100644
> --- a/sound/soc/intel/boards/sof_es8336.c
> +++ b/sound/soc/intel/boards/sof_es8336.c
> @@ -82,6 +82,7 @@ static const struct acpi_gpio_mapping acpi_speakers_enable_gpio0[] = {
>  
>  static const struct acpi_gpio_mapping acpi_speakers_enable_gpio1[] = {
>  	{ "speakers-enable-gpios", &enable_gpio1, 1, ACPI_GPIO_QUIRK_ONLY_GPIOIO },
> +	{ }
>  };
>  
>  static const struct acpi_gpio_mapping acpi_enable_both_gpios[] = {

