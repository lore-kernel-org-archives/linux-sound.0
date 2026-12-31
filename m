Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798735011;
	b=w/DRtKF8bEQYphTs4jx+d2K6DOboTp/mYU6OrjddNmYxbnaX4v46stMMr5eMHfqmWW95
	 obRWbQ4VynmVKGBvxKplDUSXn8DdLV7nv5rUqlJrPzOujC5qeovvhG0c6ZeRqRWzG3IGg
	 0jMF96OjMSp21UgPppZnxXLAs92twjAfsDdT7YrC9Ny/DaJ5DpnsCg/6HtAKJQGEbXanV
	 CmrloZMz2RuZrXtXOf45W/ZagwcHoeP4PIMsVGfEl+VeVVm3nXY4LPkpbl9q2EktoiMl7
	 n0P2o6dfYCBUDJ3CnFhqbHt9HLXn5DKnRWSjlTp5tkQCag6/tw4ad1OhgGTEZgK2GTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mvfJhLB1hRqx2cbDh/iIEo/1KLXYy3QSu4WPLDJeCNU=;
	b=EPBsuk7w8Hs5XnQkOlFWkZl/piMtjnCn9IFCdMengKEOn/zNGMb0e93DQgG2PyJX4PKW
	 o69pzo735IL1B2jY0ER9HdSJUsK/mtly93OQhgZiFyRqabIGhG8jSdZCr/ppQh0OKe5or
	 zwlDZobgubTj4jsiAkcf2ObnBIQUP5DKhKp0i3nSCDMAzplmJDr3ghH6aTJq8a1Y2VWoE
	 0Yf2ASZRjJVYdTMjmfBmZCpp+M4AAD2vYeWkkb19UJ1T3G+qL85Hb99SU4xXXtX1zhlUE
	 sCDTWV/Qh1qzqwbnhpW3BqMVjc8KpuiLUH4bpFnesmtlpifzSBbMLL+96+bJSl+uPKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EH/7K9vZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5947A606A31F
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 16:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5947A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EH/7K9vZ
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1d77971d06dso497646c88.0
        for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 08:36:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798735010; cv=none;
        d=google.com; s=arc-20260327;
        b=nquZ6uq8lFPW+ztazsI1MjiBwgCvJXq5/8IIAAFOdYc2aR63UJJFM7V1iGLaGUeFRK
         9TGSyc3MtDK2q1cB9W5n/KT0HyDhkqnClMo0rIlgD4otmmoD87j5c+LOhCzzu7AcxbeT
         /5fDu2qFpHDI4FmbDdPYTlq3ZBGNNrRSDpwo9qcLLxcrlcJBo/QF0uVMLUvCCM75rkTf
         j5NImxA7VV4VUg+kp7ZnoIo80UPWQlEAZMXRTOiiRviIGGQ/ILHjyY1cTl6J5D9NJs2i
         1qNTUdz3UatpXx1Ccf+hXuHRrkMrZP5f8WVpY0WAbNTYR/YUF6SWhN6sxizD6c6SV0su
         t+Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=mvfJhLB1hRqx2cbDh/iIEo/1KLXYy3QSu4WPLDJeCNU=;
        fh=p7CUOxyY8TzyNCTCIVV3NX++mmEN/JnZR/Ah1sU5yYk=;
        b=Ujb9k8IZId7HBPfVnmB8+/r/dGxZBTGi0FBg1ZZNjnbMCOyzX12BTciT4MTgzyw/mn
         x29CZmNIqzZTQCEXJWL4+ZShCaFERL1SrFTkatM2zrjhmkc9gvZhu+okVSWUp4szvK6v
         rZs62ryb3qDSpCXg5pCFygMOtrhlmDpWEStFA009jf+nZ7kvYCLLD3QHFDeSpcP8jxlr
         d7q0xP4RrN9I3P9RqIPrNXl6TptUdq/pl9/zJstGQMiCPjKOzWM9m09rg+D2eXgtufXM
         xf854XKz7dS4nJufY/Sbx19f6/CoRZDXgk26uWZY2MZYvpir/aghoFXAF9ulwYUpX45r
         2SGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798735010; x=1799339810; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mvfJhLB1hRqx2cbDh/iIEo/1KLXYy3QSu4WPLDJeCNU=;
        b=EH/7K9vZHbLeU7pUBrn6xftBHXo48qI3OHl/RLULl0UUsLnvxtzbAw+Hc56zxa0ZUO
         OF8zRy03lGG0J9r2MrgswgLuPWUil5zD38IJky6VfP+rzq35gKXUgYpm+YAgEwdaQP0k
         8W4I60F+52faiaRGzMBbB6m13OiXSAPwhF2qCXuSLUsTy2StwkTEdHzAdLVWEcyuhaUZ
         Kw98wmsM4o4NhU93lLCdmpHKogLtALkM22Hr3Fiwpx0zH1CKT1wDahLUu4Qx5Q/relBQ
         tFWybvllvdIw8GBiKoyDmg5Duaa9jgABntiJehKFhLDXRL9Y+RvA71IAE+J5+6QmVMFs
         2OeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735010; x=1799339810;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mvfJhLB1hRqx2cbDh/iIEo/1KLXYy3QSu4WPLDJeCNU=;
        b=GQogVw8gVVL5SiFHOoPNk2EOenR7ljRBFlmLKIDy+W82lhIt2YFHw4kbkLa0NOzNzq
         okbqtHRq/LHvMqegfadpAHn2RFMgbaZP0g7q3dru8Av1WUXgUXKyEGT/s5PKBoaNlKrQ
         xAxRZ6bA0GMmo1rC1JsOyLDk70fEIJyj6rQKQkT0qpVh56zGB33w5jdRQceVHKcc21AL
         jUSZm2hSafKCK8T02Jx8OZyLKrD1IbFMZXRBMq2Fsp25hoPcW/8AnMz+9YgD8+5IyeO4
         Z6d1vrnFA45cH+uJWQ86mjaxKf8bd1QfV1KoMSc4IH4lFDms1T5ArY/KC87QZEX5OzmG
         yEFg==
X-Forwarded-Encrypted: i=1; AL+hErFUqq7hVvy++rfpdAvRf3SadcsihPrVyfWrEm96KnR+/8krCoxehmEBIjQ0HGc00Sfl30jdnD2AKr6FOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEgUpLKSMBAaarcnSrD/D6GK8T8dMQvV9cPJPozN5A8CWtM7gTr
	fe2qnLNOmqRtlK0t7I2hzaxmVuFuYPrjg/scIXG/KcXJpyrJC/bj5baRQeVovUUUVtpBU07SJuM
	5PRy+O6ZbcrKbHfRkn7+hAuFbH7JXs6Y=
X-Gm-Gg: AZFdTZet5uchvu4ci0Z/pv8TnISwTipBdv5R7pR32X0GXzsUk8y2bDSCmSMqpWNn01y
	771nVjvveh019XfQwN1y3MFl2uFbgRYUWENN2g3aeBiDlWm/Vh13tHm6MexCnMymKt6+QruX6sK
	+mX7fCVHOZNBLf6JWWOYKc2jO2CaQCwRI2FUAHlRdPC0isDbYsmFjXAF+K1/C8rl2vXjF7/l1Zh
	xv8YR8/Prr2HYVPzsX2VSr//SUyZseniiu8ntqPWnT3iEPuUbFSKyE4AWVxXCYstybUa6ggaWju
	IwoyM70a4aT4kR9TSLLipf5DaJKuUXL4fBzfHpCMdoRPUjK+A8TR2l9bnI4vA5BzvooFDA9Vst4
	Enmhw6rIn1YUts/w/gEb0iiWeMkQdyhUVuvDUaeFfdPHfDJKrtNcHyVyTlRM=
X-Received: by 2002:a05:701a:cc8b:20b0:1bb:cd1b:ced with SMTP id
 a92af1059eb24-1c9b6885df3mr25377186c88.11.1798735010480; Thu, 31 Dec 2026
 08:36:50 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 08:36:49 -0800
In-Reply-To: <SJ2PR11MB842438B241F9FFA7060504AFFF2FA@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <59a8eaf5-d406-4996-8834-e45a8c45516f@gmail.com>
 <a965bf35-5735-4ff4-90f5-9a85edf42a98@linux.dev> <CAFJmquBr_pwo2kvmrovjQHkAN2Tbf0GjiubFn_xVk_S5wq6FNQ@mail.gmail.com>
 <SJ2PR11MB842438B241F9FFA7060504AFFF2FA@SJ2PR11MB8424.namprd11.prod.outlook.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: wu qianyou <qianywu@gmail.com>
Date: Thu, 31 Dec 2026 08:36:49 -0800
X-Gm-Features: Aa3M54o7-W_CGz7L3yfyLmQ51msI2bhSg8WqJGwwpGSQhZ3sK9t5AOlxp_6gGqo
Message-ID: <CAFJmquCeQ_vxj+j117tQ5XwjaafxpAE85Z=bOY7eJRb6W2yBiA@mail.gmail.com>
Subject: RE: [BUG] sof_sdw Xiaomi Book Pro 14 TM2424 speakers randomly silent
 - SoundWire link 3 rt721+rt1320 bus clash
To: Bard Liao <bard.liao@intel.com>, Bard Liao <yung-chuan.liao@linux.intel.com>, 
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: Vinod Koul <vkoul@kernel.org>, linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bard,

Thanks for the quick reply and clear explanation!

I switched TM2424 Link 3 over to the combined 0x917c setup (PR #6104
plus the TM2424 Link 3 no_dactqe DMI quirk) on 7.4.0-6-cachyos at
2026-12-31 00:08 CST, and verified live register readback:
  VS IOCTL = 0x4, VS ACTMCTL = 0x917c
with both RT721-SDCA and RT1320-SDCA attached cleanly.

So far across the first ~24 hours (including Battery usage, runtime PM,
and 2 s2idle cycles), Link 3 has logged 0 bus clashes and 0 parity
errors.

I will keep running 0x917c across AC, battery, runtime PM, and s2idle
for a few more days, and if it stays completely clean I will post the
TM2424 DMI info (Link 3) and test results on thesofproject/linux#6056
as requested.

Thanks,
Qianyou Wu
