Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294374;
	b=FEsstWo07Tc/MDd7Bnx08hQJnvg4AFA+QUFASUD5vOe1yjrfW+Bnzvc1R8fgXrkIS6vz
	 nbEnPzE9IUmM9NEUG/3pp+m6+vH7wLU2UQMIkPO8GnznC0LFtEj4esoLcbJOZqvn3Q4QJ
	 UNzy7GBN7L5naTN2KuwnOxhf+DckHa3MKfnrnEdjSowNwNrPykR9KcjWAUn3Kv3EKfIC9
	 /z7so8haLb0pYoh2ncRzeM2d/AuKdSRJsmSfgGx7zXGXuZIoMFuR9G8PXgzHDkY7/VOpF
	 R050ObZXgNHq2J2AuigkzqxJFZPBDvUv4TV7w4CcXvfXCq6RWeTwjzRlfEl+z4HE/uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rL8i6f9DVZ4DOqTx7LGohGWOjHb8gB3K7zSvbcVRknA=;
	b=YIkPVsCm6eZIGefx4pYuBElX9/hCrsQ579GlkRWuCNSaMNcyXsqNV0hvo+sJnnZ3+mK5
	 yK1TkpcBzjZz1Ue8gW1tmGu98uU2pMiiESCv/71oTH0FBpvALTc10ytLcbRH1bUik8s8W
	 9JZuvR90UPLkF2LiBWWMjhBd7ADdxdF2noi8nv+22jJ4YhPnXgSuSdVst84e0MD90jqVh
	 Go0hS+Z1otGBK+mtfv2InJ4uOWuF4xjGbxctrIZIli1yGhLHeteuDN7Fv73NhGEMrb/jR
	 UvGJi7EPH7Hvt6IsTyX0Nau4ZfQ0n+NkYX1v2xTXVbw9Z+6nIWs6MVMWleO8rDH47xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UPdCmt8q;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F77606A682
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 10:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F77606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UPdCmt8q
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so109996415e9.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 02:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796294372; x=1796899172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rL8i6f9DVZ4DOqTx7LGohGWOjHb8gB3K7zSvbcVRknA=;
        b=UPdCmt8qWTlXQxga3nL946HenpdpJCnMFhxOfDrG57FygItaEMHh+YWoJRp2n5c+NC
         pEl3ZpPBpCoec3wBBkF3cVxrmD4YYX9WMeOm8TwAxRszJnN+S4cFgSLVKPh2dsjNasVm
         zjL624ea6/LuoUB/Po12kZgmoFXpzZN4vDUP9KQa4gteC41hV6HY4si4bha7GsMT5M8s
         5lu5F2/hW2jfAo8D9f5aRJMNYMDt+XNxcviVwDlJNpTg7+V3rW1QRlXJIGrapjVZn6Gp
         EfhEGJ2BW9we1jTFvlN3CiQMIEJnuzLbVTGbEtpzJNxzys3ZFiQlycCg/z9grX0FHtyS
         u9zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294372; x=1796899172;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rL8i6f9DVZ4DOqTx7LGohGWOjHb8gB3K7zSvbcVRknA=;
        b=fIwfLSgSmCdCYigbqqueUj6LnCWWFeIf99ZYSGPOwoFFq+VersyaJ+g0nBuBzjb/oT
         CWFfCisopHmjH0UII/3vAZfSTJJcEYAz0mQEZwMcpQksi+EOqDjVXxvKHN2rIYjE87Kc
         kbrnyhmzHpyabZzzmGnGRBkbmKRXaD9/plKE7zqWe9MY50bSSZWTj9UAnGVCDKEI7wO+
         DwQA90PZP7rEQMgAa6qiS3lfiuyMON+UVZEWHSI4zIunEmNPtKp4NJtSXoqnu9ebctNj
         1WFIYJCiF4vVo6eDLnl8qeasxMN9Brr1G7aPS3xBxrgegvpuCQBSYaEaL/kPlgZ4E4WX
         QJcQ==
X-Forwarded-Encrypted: i=1; AL+hErEQDauL+8funtSLLXGYhIE/ARikWmmkJC2nQxK2FgL4WFkFlzXpU+oz0k64yDsKTsucSPaBmYLXy0qFpA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8dvrrl0cYUDzhEv/n1h+lsOwcBUF4o9t2SIh4zQFRZrNzqk8Bm
	Y0QCUe8uj2ig8URp02jS0Fi/6cKcThhC4CQm6isF8mGK+lYfENRdXcEL9aWF1q0TCLE=
X-Gm-Gg: AZFdTZfnaxFjMRVSVhzfN8rsfyD81XIxwZmX5w70uOYGW1Kcakb8N7L3vzIbUltMSFy
	A+9JazacpLwRJ1ut4NCKnepUKYBSPP8A/DybTjeq2NV3TsFtu/+Sn46giEXULlTL3Qoq+yz/Hhj
	P5kgOw0+Y3+qGtDej6i6QhCJ5iSdwX/kcYe39W2zQLX/RpAixDNKowx4VwjVlsBDPrj0uqe/tLZ
	8/7UPpGkkL5kx6x2xm/AepTFe42FRleMK5g+xXfaFh2p68JRC+Mbv9mg9VJGQhh2ZoNdze1EdB+
	IXqUedsWKK9w0n2suKykN2ZUqXArrrD/s4+oHX/gs2cDJSql1+KI6BAr2DWmlwIENmCopn6Dzv8
	1fdRASNyLNaR4XBamK40amIH5tv/sJSYMZPPFGzlUDR8IwU0JOOu4L4pX+OzTNr9VAV1ZDLIFbV
	OGsXSUDN8NvPWB9tLS10R2g7XAYz3E5VI0EkfHUAP8WlltxCnJ8P+PmHWboOxAT19AKvMvbR1tz
	45ZmYekhnF77Irx8GZrVf9esmmd47GdRGWCcN5SNMa4fqRw2hooLiyerT7/5Ny/+JeC1NDSWdYZ
	PfKcXTbEPAdfkS7hF3WyrUlTIgaZuLhCQiWDOF96+zaHW+k5MTnqTPHYUW+y4U4CYcpXSu1ER6D
	Gf6XcSE5x
X-Received: by 2002:a05:600c:5246:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bb887fe892mr892634395e9.7.1796294371548;
        Thu, 03 Dec 2026 02:39:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm52104925e9.11.2026.12.03.02.39.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:39:31 -0800 (PST)
Message-ID: <87f9f71a-97f5-4d3d-8e90-c1ac8f579a74@linaro.org>
Date: Thu, 3 Dec 2026 11:39:29 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 12/20] drm/panel: td043mtea1: Attach DT backlight
To: "H. Nikolaus Schaller" <hns@goldelico.com>,
 Linus Walleij <linus.walleij@linaro.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
 Pavel Machek <pavel@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 Russell King <linux@armlinux.org.uk>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Helge Deller <deller@gmx.de>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Peter Ujfalusi <peter.ujfalusi@gmail.com>,
 Jarkko Nikula <jarkko.nikula@bitmer.com>
Cc: Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, linux-sound@vger.kernel.org,
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pwm@vger.kernel.org, linux-fbdev@vger.kernel.org,
 letux-kernel@openphoenux.org, kernel@pyra-handheld.com
References: <cover.1795505160.git.hns@goldelico.com>
 <163581590b662ebc7a12ccac3cc191b9a3ed4240.1795505160.git.hns@goldelico.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <163581590b662ebc7a12ccac3cc191b9a3ed4240.1795505160.git.hns@goldelico.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 08:25, H. Nikolaus Schaller wrote:
> Connect the TPO TD043MTEA1 DRM panel to its backlight described in
> Device Tree by calling drm_panel_of_backlight() during probe. Without
> this association, the panel does not control the DT backlight.
> 
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
> ---
> 
> Notes:
>      Changes against V1:
>      - Explain the DT backlight lookup performed by drm_panel_of_backlight().
>        Commit-message review assisted by ChatGPT; code unchanged.
> 
>   drivers/gpu/drm/panel/panel-tpo-td043mtea1.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-tpo-td043mtea1.c b/drivers/gpu/drm/panel/panel-tpo-td043mtea1.c
> index b18af526b54c5..cb2fa393591c8 100644
> --- a/drivers/gpu/drm/panel/panel-tpo-td043mtea1.c
> +++ b/drivers/gpu/drm/panel/panel-tpo-td043mtea1.c
> @@ -450,6 +450,10 @@ static int td043mtea1_probe(struct spi_device *spi)
>   		return ret;
>   	}
>   
> +	ret = drm_panel_of_backlight(&lcd->panel);
> +	if (ret)
> +		return ret;
> +
>   	ret = sysfs_create_group(&spi->dev.kobj, &td043mtea1_attr_group);
>   	if (ret < 0) {
>   		dev_err(&spi->dev, "failed to create sysfs files\n");

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
