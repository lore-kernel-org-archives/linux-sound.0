Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797019472;
	b=wwYj2y4H+kyz2qiYhYU/CcOAiZ9becQAfsW3Jzmt5dzWt2PfugbLuiWXn24GfLSB7zoM
	 qTY+uCOs5XwWPdvfrHvso39Hw2M4CylYl1Gy00liFjYOSDYY7X8VrkO5glgsfgyYmiQlh
	 65IjgdnuFrpChOkaDWpzz5mJNYguyb1Mdt3aB+UM2MKiMK1FOLRy5+v6JqaP/rXkcLS9B
	 QyDYD0VI3SejxO2jAHRxvDRwtZy0oNTeS+iO/H9R+bOPqbq00iwufMPl+zhvoAitKVcIB
	 u76sUHM+xGkImP97ChKQEuCd3J6qBp06paKt8paH0Lk4SAWYVZK3GUrNPpEP529C8bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1nRU1n9aiaGKBadNcQ/rFYtBJZWIITi8yFOJ4RppRHQ=;
	b=qH+4y4FnaDMHUUrHX9tRxQ55q01L/QvSUMvBv5eeVj4g51ISRByz6jWXd4IQUJNkPwT/
	 k6tlKyK/MAwWD1tWB3jgUod49eO+H/4vDBb2Ky5VBPaISEruAt4eDoOrSjchiWN5X3M9p
	 pG2v/xfLBXCg4r26ky8BjXqg7VAsgN1So3wSilVQMUiPM2SW31IYTTKNTE91ix5vWFh2E
	 0Q7FBVpiGQDV3PWJAkWKU1o694up0V/Y72BL1KE3xT5Q8VPPUOftjEaZ1/XnT3YzGnwbe
	 0YrPog60Qs2WK0vSCS2+9bHMB9rigkEeHEo/lgtUokvQ3jbNkHzyp9bRziE8NSbRIHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmKXMsZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F80606A325
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 20:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F80606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmKXMsZH
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db0791748so1282887d50.1
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 12:04:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797019471; cv=none;
        d=google.com; s=arc-20260327;
        b=BM1rivjMP8rx2wPIS5wrBPV/38Trcg20BMHDRzIlxIpy2zeKVHNjfjVVKI9yvUCeVN
         4InrrmdWNLnH7dlVdoMHoDRAuewjO1RxeJTpYoHJJph+ZtpI0i/MgTIJ4pdC2cX0gzpq
         408PyURO3Y16FvswKj1Yc7rV9Zv7Ow1zyO6dZVgx6UZCgQjcP4MQ3hJEXWP8Y+pQg0ma
         yvTVoPKorfYAjS9JNsSYthkJ6BC4MWvArtwBZRNiXtqZ3cEv2Gz8QFvgaRBctXsKMr46
         ttkMvPgf9H4tBmbGBywSNWlpb6I/P6+VFUcxQ2SViC5AvUCqggOZpTlE/+dqabPeO1bY
         LrnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1nRU1n9aiaGKBadNcQ/rFYtBJZWIITi8yFOJ4RppRHQ=;
        fh=UqBSl82SrSb8nDUFtSYoz6FF1xtnSISI7Fe3C0bRMp4=;
        b=aSPv/7MTQo0t59ZW6O3jrvL3KiJRfur4e7icOAonTZpFQ18H+eu+hIvnO+6zw5Q7A3
         tbxGKtKVN4Fukl84VqJWiz4biskWdevWh2WHyy9YkjNljl6r0XpVRMqGpo2y6oaZFyvQ
         HilbP8kWHi3SssAWxEvs8ey99pQwpsf/LQMUSzQfOzG/kQ0QY1mx8b1TSCVfSmNcqRa6
         W/eX930o2EF2NevUfe4D+scBT7R6WtSXc7/xe/GnNzq/vu0l5xdr6Vr1vMoRp+Zt6C7O
         lF4OKaSEg8/q2vGN2PZJiu7uAH8Q396XA7nW/yxvWjP2UmjXveaCI9+VL3MQZWBKC76S
         8LbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797019471; x=1797624271; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1nRU1n9aiaGKBadNcQ/rFYtBJZWIITi8yFOJ4RppRHQ=;
        b=fmKXMsZHzXFJgq/1D4k+uBV774iRQWcbRVc+HyjbqHmZyu8I1KWZ4Q1/8fSzZQo7Dr
         Id8n41sUWI/StNc+rXq1LJ/2+7xO4Sqzt2Kq6aHJRUoIwgRQ4Xv0wIc2jk+3kOfrulIm
         gQ70902nDmvXM06950YihosHd3+uSxgQWfUbs2ekItlZBSBqno2Q802djP8FKtoXdilH
         K0rBPLQKu9m10PWW1sX3wlMWPhIOejpMzxBL0aBpPbovqRPbuzdQZFOfMPa0HAII4u4V
         iKOgAmzUU+OEgam18UjRTnerSCVVMqfUkKd+15ttOg5chFwe/bv0Jr2vOWu0lmr0Wpdj
         xfkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019471; x=1797624271;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1nRU1n9aiaGKBadNcQ/rFYtBJZWIITi8yFOJ4RppRHQ=;
        b=AOYxfY/Z+VyhQyPhFD4ziwPsWjO2E5K5TgAOtNgM7XxTP9lfq9Nqxp/2t++gKUAkP5
         A+R7lVvAMOfN0BpvswoTfq6whJghFdthniE7EV0Ec9AEL0wto/7kD7RYpMtIqoA7laxZ
         JDmX+JQEtJGPzjy8VfUWPmlglNQ1TyRbNpebyYzB5R/uRpWnO0MjVymWLsISFZ/H+2KA
         JV09Kryz4RUQYQGB7Lj63yvWPsnGGKYSLgEqrcsPIn93T2pg80au4ai6YhQxzh3Z3csX
         iVn88f6r21kmzuT/h0nRpySXSvTvAGDmQ4f6ULzW+BISo5F+7ruFr3pVRCEAey/s11f2
         rEmw==
X-Forwarded-Encrypted: i=1; AL+hErGrIMAAqaY60KTOPR5TrJ2+k4FCILt2vnH0++g6cmr2aw3Rn56RKWEK/JgaGhkQI1tgPrvwxzdYSJKXVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHl38phP4X1FjyhgAOhmxQrYdoQP0eTfATzG9a5Z9tQszmudRIr
	Y5/+HAGKltQ36UezDnqAdXDgpAQJ1GpWaogiapEfzUlQlBfxGcmbXDLp1JSZz/hOOk9ykm7/483
	8EbJ66QN60WN9Gk0jTz73qjCYeCc3siU=
X-Gm-Gg: AZFdTZdFT09xVipZbsFu02Jys2VIrzqqf3SN8EgMCyD2n93P03gHFgURbZuM4v19dYp
	V6yXHM+p730EBfZBncXUX8AkffvvPw1EQso17ujX83HswHgLkJFr3D3UD2Aq4WAe8dGgOiLaeHY
	ehalDHKpZ1SFJ7ShiA+q+y06RNDTq6V62nROs+ejnAhs8kuecEW5l4o9uhXx2kbArFmClp5XDEe
	N2Vhi1ZUdu92Ap4EX5K6Z2j6YMQcn2hjqLiUpAaUi/5+x5j1Yi2xFeRIQZjxZhmxIth5RwwJzo5
	i4oRsWk/tu01ao5S/z63RpkLsYs5VaJt578A7xrMEthy9jj102wDU/3ehim5JZYXSgHy+Y2+RDp
	xZC275t73WfUTexzFIWleSKYU+OZ+R55qpmeeQp3exvJrKIXojgabwy4o8mI0vwNBWKuxttvRd1
	wMavN2ZUBSVZFE4EiXPpw=
X-Received: by 2002:a05:690e:a47:b0:67e:653b:313b with SMTP id
 956f58d0204a3-680500a39bamr2130581d50.16.1797019470777; Fri, 11 Dec 2026
 12:04:30 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-gsx1000-v2-0-0a0f20f1a2da@gmail.com> <CAJBC9hjKuQOrjg_+n8wd4MS91pmTVM8Ng+LLu2gA0OKaF05wFA@mail.gmail.com>
 <87mrqbyiow.wl-tiwai@suse.de> <CAJBC9hjixEVur5_robyzXgJ=K71v2YqoQs07RYb3Q74jefGvWg@mail.gmail.com>
 <871p7ny7fr.wl-tiwai@suse.de>
In-Reply-To: <871p7ny7fr.wl-tiwai@suse.de>
From: =?UTF-8?B?0JDQvdC00YDQtdC5INCQ0LvQtdC60YHQsNC90LTRgNC+0LI=?= <aladex@gmail.com>
Date: Fri, 11 Dec 2026 21:04:19 +0100
X-Gm-Features: Aa3M54r1xG1rDH2j3y5t5tNcrhenOEWhYfyDS6RUiDoZA080SjB-5_GeOQ5-94g
Message-ID: <CAJBC9hhuLexGJNxEZCg1=Y=-HB2tGU_FtfEtXCroP3D60CA4ww@mail.gmail.com>
Subject: Re: [PATCH RFC v2 0/2] ALSA: usb-audio: Make the EPOS GSX 1000 v2
 volume ring work
To: Takashi Iwai <tiwai@suse.de>
Cc: tiwai@suse.com, perex@perex.cz, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026, Takashi Iwai wrote:
> IMO, the dB info is a must.  Your argument above is biased too much
> with the experience on Windows, and that's not always what user
> requires.  With dB info, user-space can see and adapt whatever it
> should behave.

Fair point, I agree. I'll add a DB_RANGE TLV that matches the Windows
volume table, so the control reports the real dB value at every step.
The rest stays as it is: the 0..100 control, the table, and the ring
handling.

To keep the device display and the desktop volume in step, I'll look at
PipeWire instead. It already has a rule for this device, so that seems
like the right place to handle it.

I'll send v3 without the RFC tag.

Thanks,
Andrei
