Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905193;
	b=H53OnWjVz54IkLyhbt9MXblTvNdv1hBS2XJ2zhjsNJ7Rvmh19IlhDVuTunHH6Lo1H0wd
	 mawLkN7vXCSaAX81qBxPw/VL2Gx1n9xndwWiLiW6FTVUp/+3uS788tLa11zSuyKAsPEnp
	 ZOifQDmTs3wUVWRU8go7Ko+pl+WrVFom+uX8gK6WyO1MSnFKUg2ykfUITL79KxmpWq5vn
	 vJJfUd8FiL13iB029agvuW0ayl+zYvPGHSlVEYCs1iK3B5hWbZVP0BniFdgF6rrSP6JPg
	 RQV3AhBqjPrzSyeLP7VDOl0ZzTsLCo8PQC7z3isogImXBvAVg3j0Tt2nSyC15BqzxaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=9LXyTGGuWC0Lq3dE3Ki1XOiTNpGWNnXJy0f7FDW1iZE=;
	b=EOIpOX5/oibz29qnWARhb44RU0RXHCjpPZqASorQc0z37kNLSiIk0fZygsB9AN2ozsDJ
	 7CtBJ4aE9kOhicl4ly/w8uIWmfG9C6VAQE+ZdspAGIBEhJeoW6f59dQupSw3yxrYVvraZ
	 r3DADkXTwK5vmPyQGN60Xrh2NS9OzZ3TJvIjOfdLyO/vvSTGPSuoi7iaTreJMUymoCwQM
	 XDNAikw77dE86C1SX6M13YUVcfqj7XHC+Rz9+B+/TH3JUVFRVSPM2GH1mP8nPpM7Jil4z
	 6suoO7yil7UM/6bzmq9FSp4YnevaBbUEqM/cU8UKQU1W8Pjv2CJUpCiYLA7a7P1beug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZonBW1N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCA6606A31D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 12:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZonBW1N
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f01f296937so18851285ad.3
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 04:19:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796905193; cv=none;
        d=google.com; s=arc-20260327;
        b=hl+yh/t15tQQIkyaZYLyd0DDSIb8HWcBh7YLZISG9zaxx7411E7zN/wx6JPq6UyTTV
         5cbdCj7HWvsvw8/+kFbnrN8if+xvlw1h32+fB7e3uLzb+InjOsYovoh3iiAf3PtYrZZY
         CoTQvf3KekyUaksx5fOKkZ+RS3erIgPdxbAfNo/+rovtPdhNboHqux2rXxj6ckyHCNN8
         TfR1hAR35osHF88cNnP/S6O1KZFij5uLZGQBmHzm+XI8yN+kqijYgObGiBjlVMXcee+Z
         PgbAF38j/thg+9ONCQZHMDeFYW0/K61g14B3+VMR8vq686NzWHUULBlfzjHHUAJpmUlZ
         yTrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9LXyTGGuWC0Lq3dE3Ki1XOiTNpGWNnXJy0f7FDW1iZE=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=ZQ9eoaHjXUdv4qJCQI3SfH+IbJI4J2tX9Wccmb9k8r5pbvJMXiyecS2DCpR17Nkudm
         tZZrAsw/MbfpIxx7ud2+yMTJaX6RoW9bmpNPBsI4SR2B6IgxCIoe+ihLz5OXzD+ls654
         HjBC4NMWQN0AYAvehZHcnJsJ28973KK8VAuAv+mGcfLM0EoYg7+kokm0cezsHQFbMdZU
         Zjt7/+fKO3+wZnlp2LQX0r6Vnr4Mzpa6HA4VX7vVvOhecc5ZE63zPTIn6G1egFFO4GPW
         hVAxF6JcHol1kuKC+M2AVImDXgOA7ATYDDhaZJUeB9qA+SdXDXoQpbTkNq9NDpVqBvKf
         7NbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905193; x=1797509993; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9LXyTGGuWC0Lq3dE3Ki1XOiTNpGWNnXJy0f7FDW1iZE=;
        b=gZonBW1Nh/5ADkdHI/nGs8+oby1vPOCXar1SiGQf8kXtYBqhkw1OKkUCzaDsnxtYI5
         OZZR50O6pGHoOKv+i2GuUugeu/iu5UiVRVNlejuvPer5ynR5a6LBsT0mDcy3idwMTRz3
         EF8QmVRGldtaks6kyT15VPb98iOcjb6SJtw7eHFx9Bm9qPZq+FNCpAlbVMLsKgCD2vuR
         vWua2TsCrvf4KPRwHbPFDhwFqDj73Ox/oSW5mQKzU5k5/v4PKAXYRPknDgJh94+40mfH
         7047PzSzTS7BIe5xkSYyUnm9ED5LxdvQLVIhJvE6RGm0qjWTlWuQq6jec12qmZ1WBDpu
         wFOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905193; x=1797509993;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9LXyTGGuWC0Lq3dE3Ki1XOiTNpGWNnXJy0f7FDW1iZE=;
        b=lsv849pZfkXvxSvEzOwo6Asqu9k6aPYZurrlJg4VnxmDACIXcUzp9UHraVSog+wrPR
         QD3g8oIAfzENm/KaZ+9AyjQhaA8PP3p0Jt83V5ze0/vqW5YFN/PyD3CYKESCoQXtC9G5
         gtNgIlYLdUoMQGQbwOgv7HtiSSjGWgWPFPykHnxAYse1awSe7BhPQC8n52YbBEZBYjGr
         rEe/V9WZ0XmW/qud/udPE8LCIqPy9OvEvMg05qoseMJ1eQrhzinpjAOEm9zPMRIBQhI3
         /02bR3v274UKo9KrAXYQQ2EKyNe4mzYUuKh7LysxLFyc71xwFHDu74mrvOOMF18Ek2WJ
         Nt+w==
X-Gm-Message-State: AB4q+uGoxRH6pqk01vifGZg547XfxVGpDDqljeMXJnHyoU38GAIomqsY
	2oB2r8yx212/c6tvtOZKgFKKF2GglgPD1IQ2upyPmAR1ekVBI7NYS49TJaQzrku5xKgm53c/M4k
	00jnJI5WZjDXLdujvW9pGXT6dQuBn4wYVDHtu
X-Gm-Gg: AZFdTZcQziehDCNTlZVmOZliGcxzuXwK/sv5HgVg9+KcFUdA36Eqklh/3svYsC9HNJ+
	E0zjuKXdbaOe4EZVPQsrr9b48v1yXS4UCK1OidqxsuUAwMRpZEaFhKvgAVKXREmn/uKIRhqH1R6
	UkZrhaerArUW82ZHtVxxbYhn9SdLUm5lFs1OXQV9RtW2HmZFAx3cix2YBzgR/g0oqumoJ3Mfd+f
	SAy/Bxn8ive5mzXPiSRM+jTicWnKJkVjXyUdiSPASbcB1VcIZJtNowCoAaRs4EIWuZoFiGCBzPc
	k0sKts5pUdFF4LU8Tit6tAu/hTFaw2u34OH5OvnYXqtSx2/5HDTn36iVi4XpflquU1WSgJUuBdf
	ZSp+JKyydJwOxzMQ41MOPSOitwxWOZnKYAWp8xfbfmynanV6FYWzLnkXfVjoP3UXqqXZ5Lx4XDv
	QzPTMElObAD3Nppno9+rfga4kigXm+8anqBEK+e83B7HcevOot
X-Received: by 2002:a17:902:fc43:b0:2f0:44b2:648a with SMTP id
 d9443c01a7336-2f42c56a28emr67120365ad.42.1796905192804; Thu, 10 Dec 2026
 04:19:52 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210114805.355101-1-phucduc.bui@gmail.com>
 <20261210114805.355101-8-phucduc.bui@gmail.com> <sashiko-outbox-260978@kernel.org>
In-Reply-To: <sashiko-outbox-260978@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Thu, 10 Dec 2026 19:19:41 +0700
X-Gm-Features: Aa3M54qUa2i5mvrfQOmkg-fMN94XTAjF1SxF7Be7tv9Vbd6F9gDuELZluuHaxfE
Message-ID: <CAABR9nGn2cFEwnKLPpb7h+GYpLGyYBrspoE95-jSa-CG77_YsQ@mail.gmail.com>
Subject: Re: [PATCH v5 07/10] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can switching to devm_pm_runtime_enable() leave ACP_EXTERNAL_INTR_ENB
> cleared on re-probe while the device is marked RPM_ACTIVE?
>

Vijendar Mukunda pointed out that this register write is redundant and
can be dropped,
so I removed it following his review.
