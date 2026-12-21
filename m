Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896731;
	b=AP4JqIIr4aWu9dCepPyxQAn+KFNxLQ3DO8+hZPZGO32OgyFXIieyR9kaD6/Valp1AoVY
	 SWbvHLw2bGrT9lVY8qHVbChf+UN9FLHnBdf0h9dK5Motwbzl+I8waLgL/v2XH23mHQq6w
	 aIOVTYmZzFnslVId+Vh6caILcqaRgjTcpkOG0GIez2ZgEMrlJG7uN98nN2ZMYwpRzgpJd
	 nAWQmdFUBgDg0xcqxnPTfWHxShHWXrDhwa/ejvDe/k1Q78n9GS1Jxg633VChZ3swH2xTs
	 mqUj5jTDtDlRrHBCwutuQEbPEiLxEsakX3kQczvQeOFAmMYfsIwdBPDpDTvtvcaIgUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zs/SlHh837i8S1JHXtIZb3d0JyO/nr/CuyjXxWdZgXA=;
	b=slc+EKp3EiEHgyses4bNG+DNiloQpYNQFstW5bDvDSIHGwiWlURL2q/7Ohxf8Aabx2k3
	 SCtM0PbBwGDQMv/oUvZK0WqNYrqoEw7dxP5qIrBHWv6h1ir02hV9PstRYOXskvptq2rgf
	 /GTH8LFoDyWxqzqYXPMfD0gXyd7wd78acGAFf90T2ZnR8sAG1jYsKz78l+ulHgMKJw7+v
	 TsD/qf0hO/h56qeUV6fc4/mcHLZOtc+p8E8UYJo+5nd+Afl0esmDwRXQkurQ0qpTeYE2e
	 UuTEz/yQrogS7plxYoyYXpmReA8smrIssKiCPZvg6rqieDFcyg6u+sw3THkWMQI1Kkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jo4OQn3r;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0F6606A334
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 23:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0F6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jo4OQn3r
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-50a5ee7e950so88881fac.2
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 15:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797896729; x=1798501529; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zs/SlHh837i8S1JHXtIZb3d0JyO/nr/CuyjXxWdZgXA=;
        b=Jo4OQn3r4e85uuRJOzM3udEX4F5r13MzMgOvHuGzfyMRPd4Q94PsH4ijS5eofricst
         YwizVLCFt0q21Prgeejx2xWh/9YJ+gBnKhbZ26t8suOcFsyueNx1Um6Z6gy2t+IyxHvV
         Dxrifg7Uiw2udmlShK3OSx95qT+lWdi4LuW+8Ij0hxzw/10lAmhfTrVyG0zZjClMH71y
         FyXM1LGDBbvpvyScxrS984EGS64VWYAkLJMXrX3BLvBmkPi0n5cVEOQtj9C/qwQo3AAN
         u4SL8qcbk/VqkLYrKarVOEcZcIFjK2ZElFSPwm8ql5I6lh/1oWSDHGYfoAbMAsUZ6xom
         qI9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797896729; x=1798501529;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zs/SlHh837i8S1JHXtIZb3d0JyO/nr/CuyjXxWdZgXA=;
        b=PTa9P5blTtra0Q+Ue9e645+J4zp5Dy/CBEvhIuxHR2ec98Y3ig5e+J5rNBXMPZUjGg
         zMX5uTRPtaiD9vrAK4K0q9H1Egf+beOgn0qw4o0aNcyTJaraJr6IAPmu2arZVMO16a0n
         x4c6u6OiUzGUoURUaARkQLzzIpoNnBs3s5S8c7YB02ifC6AZXu6+gCR+jh9FXgBsWdem
         mh0wRAP9wwAtbeDOqRD8sTnEaWCOPbOJA1GaDYUORd6GQfn5GUZ58wO5e2vAsRaYLa1t
         k5XFCGT3k6ZMPZ89Tbn5EzcaiKi99pIChfS41saxMIdgYHAeSLb3iiShVRMwpHHxN+Z7
         /KKA==
X-Forwarded-Encrypted: i=1; AL+hErGT7g19cVCY1EwI4u/IKi7DOcU73aVo/Zj5m1W1i5fbJrINXfPnpLBtu1fy0Jy/SOZubPxCwBhVtdm4Pg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFoP3FGGvxXkueOrRJ6a+Qxtg96WPK2Gq4wfip6z8EFrjjzwIxr
	7VftIfeVyaRT6+VMvOtoNldpQRs67t+j8olr4+c7bXp3TL4DK2Gozley
X-Gm-Gg: AZFdTZdB3fFc1OYMy2DBpNHBb7v4sNRu/pQF5rNUQt9qtSD8BR7ENn/02jdCOn5KlQB
	YXmsB3dE9qekAXraxlNrz47i4kn2mWxP7NKszDY14A0Ln+VtzrDZZHhqKXSdS0XW+CLkB92lVQS
	azAbEi0TJn35Urtqqz79oLQLdR7aowMBLJfawygxUdQp5b7uQVN+Xfi69k/kyudx2+mOmKHP6Cx
	PCjAyXIXjPuVe6TdS5tn/WZ/tLkzmIzzZj3t5ck1sW4Cn4WDXF9otjZ5wx36BlaUCF/qJt+aM5g
	aqi/Hwu0pzyEUdSABdcYn8tAJDUYuMzbQGuO0mPVN8NjYnQb2M3ZDB9OZY/aIHwN8d20kOazOkj
	1fVU17+4CnsZooG+4msKdIjrRhIjNBM9xcFSxni2J8bCKJImd//tIWDjJfcLsSOkRbxmgG2o/pf
	0a3HHIzL2ZjmFFcXFv8A8DLBHAT1rbYP3vEZyVcX9qVU3mo2UBmerMQwgi4CfGGfXkwWbMcxLd9
	RDiSmx8phHXP7ltkfrFs6gViDM0kmWKlcigupaqG7/VSJgs79jr7ONRIjFLSqVbmYoKfIdN4QnS
	ntuT/ws8gHoJL2+EfaJmcC5dOdyNOjXu3dKJTTje+UaPUZ2I9IphF6SRBrxQ90Nt45zej7bHFOP
	9/8km5Ox6Aot1MTboTaRyYo3rvkNTAEg9i1jlyR4=
X-Received: by 2002:a05:6808:508b:b0:57e:911b:93eb with SMTP id 5614622812f47-5899d8b08f5mr305143b6e.11.1797896729509;
        Mon, 21 Dec 2026 15:45:29 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm5868087b6e.11.2026.12.21.15.45.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:45:29 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: =?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Mohammad Rafi Shaik <quic_mohs@quicinc.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: wsa883x: Disable vdd on all probe error paths
Date: Mon, 21 Dec 2026 23:45:19 +0000
Message-ID: <20261221234519.1011638-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aygxkxYo7yHzhtlZ@analog.com>
References: <20261220170019.3834498-1-bailuyao1997@gmail.com> <aygxkxYo7yHzhtlZ@analog.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Dec 20, 2026 at 08:52:36PM +0100, Alvin Šipraga wrote:
> Just use devm_regulator_get_enable() and convert gotos to return ret?

Yes, that is better, thanks. It also gets the teardown order right (vdd
goes off after the reset line is asserted again) and covers the two
cases where nothing disables vdd today: unbind, and a failure in the
driver core after the probe has returned 0. vdd is only used in the
probe function, so the pointer in struct wsa883x_priv can go as well.

I reran the fault-injection test with that change: no failed probe
leaves vdd enabled, and its use count is back to 0 after unbind.

I will send this as v2.

Thanks,
Luyao
