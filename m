Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797508077;
	b=QLcgMm1X/k8rPnsfMPoesZuD0EUrNkhd4qQHpISaCC8XlW0BkwMDeNaSruEThtmZyf8s
	 mEBriPLaMTfZbF4SX4cxDKP1g8g3GdBCcyEkAivr07i9XDxDcLUtCyPBeMCR5scRwvgwb
	 Hba4uNCSTQSWmhdBCPKzJYNNLCXY5Zi+DifhlNpKtI80mTcixiFZuI0LLTw1OI7zGYzLx
	 LwYPBuvuqkSHS1hwZ7nmSkxcxfeLPz2s8CqIeX/ZfC888jznMJQvb5s51zl/Re7UZb0O9
	 uIGg9AfO54CGH4mLk58KhA1tbMmtdLTyUADxGds45V+Ka+QaNqZRCArahCHUSQmbTRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qb6AP7OrukXC4irGdFGeZwxtcyngumHcVdHsP9naZIE=;
	b=TUe4MQHdAWgTpVN7lpRmBoRABxd3Pwr6YJ9ilBvZSS6VsI4GGnYJ+xVFrzn9DQvMoBJe
	 zMweuqldtQI+3HsA7LH9pQG914Uc9gtukHyk/3wMxrw8W4PXbpncKWXynkR1cU5/uwFjV
	 EIFgSBn0ZZFw0V/53azroWAc/SHvsOa8dAN1JhT8+K/tC5cwY5iDZR9c5/fMf9jKyljcS
	 haB1hdONEcTaLwXPnVpYC89DHai1Lcu7k4CAl6tFj+GzverOBfcaqKbP3aRKtWkBEfCz1
	 hrCjjr0DVnBw1xOf1JB5VMyzDpSw1IszweGJbbucef2GnauW8Gd9AjWOEKqYJmVeO8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EthVs9n3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7DF606A32F
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7DF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EthVs9n3
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so360487e87.2
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 03:47:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797508075; cv=none;
        d=google.com; s=arc-20260327;
        b=Khwd2+0Qxqsi/ebB5udUrpnrCLcTmsNj2TSrtSUPyh8h8oabu7FgxBwa1T+LpGh4aL
         KOfvsydgdn8WjQeLFUa5SWPB1AMVkFP1rmyQHS7WqWH3xm/JNMBX/EM3j/Jjify+6XI3
         LIf2EGHoHsmCGRQPZPxFi+nhhhgHguna4MqP3rh37hxqzyaM3biTelTd5eYQhaYEKXcn
         GDylG/xWpqjyLEob3TH5FSmxknPgFMXqGBqYZT2Ghe4LCbqSKDrLewFkRt7RcbpUpTR/
         LfHbsIjoFquqFbkeHAhgT9EYaBAQyIwuuz0MFvOPYZQ4tNdS4HU90zZBXLVR7xYmuscd
         jTAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qb6AP7OrukXC4irGdFGeZwxtcyngumHcVdHsP9naZIE=;
        fh=3FhCrdOLLQUGcdrI48Zx690gzrvNbYOacB891Xq1N94=;
        b=kTQQR8+kcGID9Y0qmk89T1D5AWC2OBYP85r54pgd3hFHMoLWS+hdtAo7rl4BFUXszX
         hpwIaQh9wf1BXdldqOLhpoxhN3xa1aX/9xEm2SPQx7GWWHJxLbb7wkyVZw/ULLo02zd0
         mjFKz2yWZCnBNCIa46tkvcaO5iEf2dG+/MjNoDMeOPMoeHlXjWj+LIkAPbXXuFAhytlc
         WZh8gSActHEGZ3p+/Xe56EIU7jkQNz9ChYppYtbWAJcttqcwI0fLoVVZ7yd/y+OVhYct
         3yBac2VTF2ruNJKiJ1PSbmvJS16N/WZTrKWiHSR2SUjA0MemGWpD1f1EnhcXhpzw+rVr
         828g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508075; x=1798112875; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qb6AP7OrukXC4irGdFGeZwxtcyngumHcVdHsP9naZIE=;
        b=EthVs9n3fWMhVRc8UOFBISyd6rNEW9+UN3NcboWq9nlunT69PLKwDcY/mvT+HCQ/Dr
         W7mD06VfdWDlp0f6SsEmqXLibt/gKH6t/mnNsug61TeSj0B8momejhOxHBPe2VxgmzF4
         l6tM9ayOzeSFsesjQgEFRcuj4Pbv+c7d6d2mlZU9rV8N5kfz35/Ti1psZy0gzLnRa5TJ
         RNIbh0+gQpfE22DvhVLSw9nR7qj9ntU8jWZNm6cmelXmox6CEMv8EtSK4K2P+tPtS9Gh
         i/a4UZUdZWIK0dJ65qgN01LIQm0yLvBHcUjLjHRGv9xayO37JHah5LcbjA4v7TndRFCk
         TpUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508075; x=1798112875;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qb6AP7OrukXC4irGdFGeZwxtcyngumHcVdHsP9naZIE=;
        b=c+AWx6ppRDvP9kseDeLkwG7DbeqUL2N2uvxlJCuoEsDvHxBt9AV96FrsV7YpgmJQpL
         7C0xYKKkaHX3YS/U8IE+hI8KtoCZWBqN2qkkX4nwTveIWPqGxTjSRoySbDML1kYjP/4v
         Wa3a5rQv0H75gpUa6ibwu4hqUN6OeNzXMtEec6+qw5pKI83ZvEjcMC+MYauR3f4euqx7
         HEX5VyQelHMPBmzreJGJq81YYXEMxCPg2aNVuzAvbhwol0RbhhmGBT00EOa/MNTLjSHb
         QCx/zHcLdkJXnEWwjDiS8qh3CTjsQdjO1sUkpocgKwZd7947KJC5vCiN4YWsl6v/fXHj
         jsNw==
X-Forwarded-Encrypted: i=1; AL+hErH6ofKUdE0Cs8FDYJX5qQUaNEnVoBGoa2eAfpLDDTwkoiqHv2gZNXFyUez16eozjQv8SB4ifL1ddZIGQw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMdZFWQeu0Y40xhb6wVcAitXHiu6s0kwTRGEK1MZmaQE7Jt5Dp
	Ds0YleveAydscAiwKInsfacSjj+Ypeqi0h/D0GLHa31oHLfn6GIxqf14SaYz7XM3UYCQiwYYjMk
	KVt3AcckaXkJAns1Qbo7IpD1cYNP95L0=
X-Gm-Gg: AZFdTZdxdV+OYleBC52N5ON2NvbeteERyx+S8UAODHdUQiSx/Udb21okLUtgAp8x2W9
	AHHfueZZxrC4wPAlTxKpF7EGs+V8Q83F18p+piNHfWuFN/Su/Bp8dqt5LG59v1JAkxhJ/79vB6H
	DVjlOIteEUhvFZwj47tGHzmq1iNCUoTHWvsAzPW7o8IrKbVp34bwXDBhKlKgm8A5BXcF5vAvx8o
	XtAb7AKIo+KNCnB28SFSpHH9PQG/2VvnulLjyj46ENPGHIer9YKhztaMutUt6pzjHBrUVkMS8u7
	3yeQvTDegB05vzHNlX4SLCYEownCO5nnp/FqQOr9yv1aXJ0KDSN9B2+A3KJiVwsMGL5kp77NGsn
	cPgrLzfb772D7+823MdCjPvqSWAnG3K0o2HF5LSdLIO3X9rrNPJ7JeA7VoojQ
X-Received: by 2002:a05:6512:3f28:b0:5c0:165:16c3 with SMTP id
 2adb3069b0e04-5c55af2c135mr452016e87.64.1797508075174; Thu, 17 Dec 2026
 03:47:55 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com>
 <179681568742.43862.10317206818155894808@kernel.org> <ayFkktCytuwUnieL@opensource.cirrus.com>
 <CANxzQdHKT3_dk0UYQ6U6ZrWUw56o9W2CY3Kufzb4YLgCqwzhbw@mail.gmail.com> <ayOy+ANCM2VyJ/qO@opensource.cirrus.com>
In-Reply-To: <ayOy+ANCM2VyJ/qO@opensource.cirrus.com>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 17 Dec 2026 08:47:16 -0300
X-Gm-Features: Aa3M54o7_3nyjX_JCUYV86TkeCnHLre6LEqYDhQm4Ht-CJBB18oarMCCZI-N0oI
Message-ID: <CANxzQdG6=Mz2VxfjbAQhdPZnnfsb3c90aLza_TjkOv+X_2JbKw@mail.gmail.com>
Subject: Re: [PATCH] mfd: madera: Assert reset when requesting the reset GPIO
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Lee Jones <lee@kernel.org>, Richard Fitzgerald <rf@opensource.cirrus.com>, 
	Nikesh Oswal <Nikesh.Oswal@cirrus.com>, linux-sound@vger.kernel.org, 
	patches@opensource.cirrus.com, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 10:01:28AM +0000, Charles Keepax wrote:
> I think all the other reset calls in the driver use raw, so I
> think this change should be fine.

Great, thanks. I'll send v2 with it.

Fabricio
