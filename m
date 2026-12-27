Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351221;
	b=D+ixtCKe/9H/+DPmaFtgN89f9r3cl+MJFqQ4RHfX2FrjXSvxpgWQmWZyICvgu/QDbfB3
	 cSADAKhvHvFuWzvwXbQxW/2PtZ+1MqG/4u3j0wLBIX2ka6QJqkjwHMmTN1EWIXJrq5M2L
	 w7FY0DzeVHsQ+oHwbb5vtzYvj10aP6huCuUvIfC4sUB91agt0aecBOrBMenW0rhEHAcCb
	 V3gAehvCsAv2avHfN8c0ZaRtXSKyYAHRH4fkq9tG450W/+IYVQaZB+9KaVoxcaNdN5+C+
	 6zFpgR7Z5+LsrF6bagJi5bDnaLCZ4ECAwC+cQJpIJDSqYoKgIHaeMXygPoCr8GiVksg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
	b=JoD+Ckkvfj7mSmypvfu0QOqoEzj/2uQkwAa0M+/CJZ9W9PiTPtzGsUY1tJKCJAsF/wVQ
	 LDJbyC49oHCqV3wuVbpyDblWotn9pqlHGT0gQMuxfu10WVjdCw8YJ3BT1eMePXIo3H7R5
	 IHyYYDeil4OU0E9oIzjFrnIgPAP+Ti1qVu1RAu4AH1QiETazKFbHpb0y0yVUsR3vru3nc
	 v9tiiL9hBgNVkC5uNIXgpWgujujAvLM8/37n4KIh+hqoy8cAFW/r7gPTftRNVj0j4FnJq
	 /WnEhdOdH+roO1FDDtMeNApaqmWhB10S5yZbBYw0Gewg8FyPN71Jx3NIVZkHEBc26GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EFxjDFqO;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 82D01606A31F
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 06:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EFxjDFqO
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1d6231bbce7so1792877c88.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 22:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351221; x=1798956021; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
        b=EFxjDFqOuPsZ8NTWMo7Vp/Wy6EnuMye/SYbvxIrpGfO6GWaw2cRp/UoZriqoJXhmKf
         bCvjASuefuQtI3ylau4JZK6WWZRGKAipU4LGLC1ExMCowVorjHbYlsL/C2pUChc0Fjx4
         kCFLVrCtKer6XUHU9q4z1imaZ1oUexe/evAsXL7XbuLzV2nc/59o40f7+H26q0Ad900X
         Uno3n9JBR1JS4S6GJwsb/bD+q22lSDDTGft1nXpOXHjgFo4E74TahNVV6RwpObpwlwov
         8Hf3mGFK0SFVr8w3Qq585YqNLRcQ524298NW5y39OmYYSYZOx5NGqkySTzVQ9cxNjsAn
         ieag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351221; x=1798956021;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
        b=cDDG21AsYRWocdibwutDV3nZPd58Va30sPgiqbEBEiBTofkLNN9Ge/kWn/BhTKoWFW
         e/1GfmEwXBHIgn/t7mwKaghACW0i7W+Ka43LQIB1Jtj+w3am8X4xehd80ZbJ2KObdlni
         +Fxp6h8+5qvKV8sL1RvCa6tovleFk6rgvpo/6c/aINPb15ILJX6XSstCALqSFgXEhizY
         hGUanhVKPcUTFpDeNwwDH8SOJAnLiMfKTpbDBrzZJoUEZQ7K299INU4eFHfZz7spNli0
         lCNDKZyIh0Shc1xqkMw+aouoh/TZXCW3Lf8GqUfy/fLHyuRjMAEd6MGHiqGECQ7hp2Kv
         0v6w==
X-Forwarded-Encrypted: i=1; AL+hErGFMPW/7tcyW5l/zjIrRcsBYv22bJ+Oc1kt5NggVD81MCH4tCMWhzFTuWQ+OiUPbB5Use6Jb+q4bXAypw==@vger.kernel.org
X-Gm-Message-State: AB4q+uECeq7fN+B7I7Kuh0ggGhItjsr0arHaPf5zGJnGM9KALaYPTdUV
	y6D6xKCsYuVjEqZNq14c+Ec4olAwK7rF/OQV62v1PN+jPLKjjTtM9HhR
X-Gm-Gg: AZFdTZfr9mltaooP/1Nio7EXumoZNLxhsWhd9UxSKQjahMeuxjZYjq2IYybtalUDfF2
	ZsPbkWOwmPfQvhRKhWTwm+urpgRmQKGaUGmP1BFianuEV8okGR2Qw+9u/59SyftUmTLCGDsU+MC
	hkPhXqK74eTwHUg0ehaqg8jQmMbJ8qV4stiMkM9s/Ap/HpWwPm3lVQ/Yr7tPBi6xLSl3KjSz9QB
	JKUvF0pIan+CTZboXttvxNuUOAW0AXREMwDwAD6b9tbSNS+0WYs0+OqYcUCnJXQ3d6gdoTIfkq1
	M7DbNrtHn6lUGEt78ebAbtKGwfockbU2g2U1pWz8/hEZk7Wy2+GaC0Ha6uFsdSeAwrRYHpm/hT7
	wVdBPpjuI9Earmdh+WpEJvPOl1DmSwXS9Gt0AUmxRQAS4exxfoP+8blsJ/K+eFYuhPnD0oZ3SR/
	TNEf3B6uGftz6pLfFrsqhtK+hBx5dHs71IHlN7W+VaRrMpzza6CnWn4hZcpCVakjJcEkyBCNkK1
	eduOrf8s1GXl+ttPIAO8tzRNDtfyF/2ha7DjcDuAPiAaPDWdfcfZFGk/ZBWehQQipN4Twe8L16v
	Gdlp3DtjlwFhxD55xad1zFBfBnE7r7Yecr9APIJa4fpUbsGVWlow2xrohPslt4rS+cYDtNFCU2q
	9i5Ej5ZnNzQ9Jx10=
X-Received: by 2002:a05:701a:cb86:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1c9b893e7demr15812470c88.19.1798351217908;
        Sat, 26 Dec 2026 22:00:17 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm74160311c88.5.2026.12.26.22.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:00:16 -0800 (PST)
Date: Sat, 26 Dec 2026 22:00:16 -0800
Message-ID: <f8c0b248c4b5740043911e91e8430d64@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno Sá <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Sebastian Reichel <sre@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Nam Tran <trannamatk@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH RFC 22/48] Input: pm8941-pwrkey - support devices created by the PMIC driver
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-22-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com> <20261227-b4-spmi-pmic-flat-v1-22-b3488aad9392@oss.qualcomm.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Dmitry,

On Sun, Dec 27, 2026 at 05:55:26AM +0200, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
>
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
...
> @@ -290,18 +292,28 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
>  		}
>  	}
>  
> -	addr = of_get_address(regmap_node, 0, NULL, NULL);
> -	if (!addr) {
> -		dev_err(&pdev->dev, "reg property missing\n");
> -		return -EINVAL;
> -	}
> -	pwrkey->baseaddr = be32_to_cpup(addr);
> +	if (platform_get_resource(pdev, IORESOURCE_REG, 0)) {
> +		error = qcom_pmic_get_base(pdev, 0, &pwrkey->baseaddr);
> +		if (error)
> +			return error;
>  
> -	if (pwrkey->data->has_pon_pbs) {
>  		/* PON_PBS base address is optional */
> -		addr = of_get_address(regmap_node, 1, NULL, NULL);
> -		if (addr)
> -			pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
> +		if (pwrkey->data->has_pon_pbs)
> +			qcom_pmic_get_base(pdev, 1, &pwrkey->pon_pbs_baseaddr);
> +	} else {
> +		addr = of_get_address(regmap_node, 0, NULL, NULL);
> +		if (!addr) {
> +			dev_err(&pdev->dev, "reg property missing\n");
> +			return -EINVAL;
> +		}
> +		pwrkey->baseaddr = be32_to_cpup(addr);
> +
> +		if (pwrkey->data->has_pon_pbs) {
> +			/* PON_PBS base address is optional */
> +			addr = of_get_address(regmap_node, 1, NULL, NULL);
> +			if (addr)
> +				pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
> +		}
>  	}

Why go through qcom_pmic_get_base() if you are already calling
platform_get_resource() here? Saving the resource pointer and using
res->start directly avoids the duplicate lookup and lets us drop the
dependency on soc/qcom/qcom-spmi-pmic.h. Something like this:

	res = platform_get_resource(pdev, IORESOURCE_REG, 0);
	if (res) {
		pwrkey->baseaddr = res->start;

		if (pwrkey->data->has_pon_pbs) {
			/* PON_PBS base address is optional */
			res = platform_get_resource(pdev, IORESOURCE_REG, 1);
			if (res)
				pwrkey->pon_pbs_baseaddr = res->start;
		}
	} else {
		...
	}

Otherwise this looks good to me.

Thanks.

-- 
Dmitry
