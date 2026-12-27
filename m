Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415194;
	b=At6d5ex7HyWJIucT6gjrR0eDM7Zu1G3vm/PtIRqf4Bpz3FSnVwvVqN/xhrszZBG6Yfjl
	 VF352qd7os4Z1+sAC+n9IqtWFkp5BRaftalrFCJBKXN1T7Y1etVesz9rsXAQTc3AW8kSI
	 A3a6YwHHZx4KaFPd/MKKJKD3bUhsfn1YF6/oo/CTDYK0dXkNZHr4GG451//XlMdvh9Lzk
	 Js2yCRa2p8e0xV4mk3YmvDcxGMJQ7BuPTiSuJ6RKRGbpU4khCZOLxq+5XZ0tFOuAfEp0e
	 aoVsQWzXxSf34jvOixoJZzEz3Au5XDEr6g98Ljy9AbDVyzGXFpnFZB+ynvZQJSWYFTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=LtDB/SqwUSibvMUI9aTG58eTGaB2jqmTYev36jTm/hl5o7PBijpBUbTLQlTCDiLdIMBS
	 bcWrBNmXIi1dSCVEQ5oK/kBdZPIqRbpZsjkkX5f+iK8S0VDrUPJX9RBldn4lRlCAyaAYH
	 g/SVnlWDM5KpSNKNySpywC1WFBuTpPE2F/Sr+c+j093bOPveJR4oHZqbLe3pDmV/FF1JF
	 bOyn2Tu0xgyPPAcvc+ETVjdUKExvZC6dGoyrN1kPvitaJMiJrVM0+OGF452Jm65pcdSE8
	 Xd1BeXUQ14sTFUdiRDFJaw3q3hgMpNwhcAIL6YWZ09MFk2OicdYFTNY44Ps9TUqpI+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779FD606A331
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 23:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 779FD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso37665375e9.1
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 15:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415193; x=1799019993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=QRKBQsgtV05SpEMHnu4HkrLyPu2IcXv0XQ1hUIAOz2k8oEeVywvguTE48ExmrPGhhR
         7Np1cWP2h1sjltXfnRifOdjVgD5SPAmUTZA33j2jA1kcK8mOSJ2RliOO67UJO+7PPv9t
         zP3TW73Ic7faruOi+yJm6gXgg2VtwIhtiFWXvtjtMhMyqZpeudaKE+azbmzafdno3tub
         jkdkbAR9Jj780nhvO8KUCAz7G53xEy4LpPvMEGpJHny48xybTvSGLMSbR7wHnMvsFwde
         2qoNB65aRLSJdyCRmJ/17zW/0xLRb7Tl5KCOM/14syzsDZCDDk9ROuOizBfjj1rv+d5P
         khGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415193; x=1799019993;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=I+yvaoACN1CjHjk2iFf1xR71YwHyyzh1+/0THTOrolOvBQ4AFaXaECn8rHKnf0exIf
         F/8Wm1AVyb7wHgd+JJQNX/2QYSRbqLXgl321sEjMTuH4bcV5XI6HnPoqCWyomoXXDup/
         uvYT0v+I2jyxLFlbjwpP3ukIXt30wLYGg1fgXGZt+Xi5tOeaGVZwYhLGOBWoPe/PM4f2
         VviFa8+1Vg97ofQdn5Yu2gJUq29n86AInanz2yWtGvOttnUgdf14Cmr2OZrQK3bekIg3
         DKB8+gitQ9UIrhdDk6JhLGKRwN+XSpwlrMYy1hx/FkJ3aXPxPIVwS8Mc7xZP14td/1Jb
         ANXg==
X-Forwarded-Encrypted: i=1; AL+hErE3hucdl1SMMFqD+b0+mJT/ORUMWtDYLXAzYsLOq8uljFlNUxRsPvp8AFXQ4+ZxrOPjOcKXmp8e+LXsZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8bjUwwtghDo/VaL1NOOokEbdlJuFWQ5i71eeSPGSQMoMgziv0
	RUZTl+A868aS85kShCoQ7d0KPOY/xPe3u7hygWdkqqEYSSulPJT/5fTlx51/6ZdoGR4=
X-Gm-Gg: AZFdTZeunOjAjXcEjlAg6NC92yVdM+K3/d9LOm/EXhgxrpdFUAEdaV7NJf77vXVYsWo
	Sz++IuJ8sL/cqzT9pPVBhYFm1s/WVmgXy7oEi7SvEsS/MoPqDII43dlRblHQRsC7cpmF3zooWmD
	VtNJ5Crj32qR0jSdMTsrWP1h+hAJnt5kwo0+XSazG+xB+b0HRVuTL405LHxEloaHygSoUtTl5o8
	BIYeYgFyyIRgYC1h3J/ZF9hFxAa8o/3GK+S2g6aH5SMx15ND1e5COG/RRZHEcsBmPM3DgQFBGL9
	4lcfOMahPxYzVDjyN6UZG4tSasFYW/fn2hqmq69RbjVae96TGUfdQmJ31ylk9uX3TkSWSqqr6bV
	BLUsKmi9zPSjBoviw44WlUhUkFQm5PnqJX921berplsp2qOwf9oTV9wT1q0TQrs2CjtcqSrupyi
	FjvZ6mwuElHuc5QnO0CFCFYeC2kQVTdu6OAEZHdsdaLV5l2kSMCw3XotL2ENrQkaSFHTlhRBOiR
	55Kza7QvAMP+0QQQb5SQI+Dmr1yMuY0v4R3xRt8WKIHgGAQtiL5Gc0k48aWua92QGUla1//A+AF
	5Rb7EnaJkd5RDnPYw/j5J3pJnLzf7BzLp3ywjKK98DuMdBSjpLu2WslP2TdG4g==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr289497765e9.7.1798415192925;
        Sun, 27 Dec 2026 15:46:32 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm637774855e9.14.2026.12.27.15.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:46:31 -0800 (PST)
Message-ID: <74ba3a4b-f1e1-4695-a0f7-8897a70548e0@linaro.org>
Date: Sun, 27 Dec 2026 23:46:28 +0000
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
Subject: Re: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
 created by the PMIC driver
To: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Sebastian Reichel <sre@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 03:55, Dmitry Baryshkov via B4 Relay wrote:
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
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
