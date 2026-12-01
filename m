Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129417;
	b=bXid1133oj8yRw3ZVP5w47v5PiXWjAxCMvepylyqu4mrxkt1QIVM4buLXJLgRdGcAiRD
	 UiBeJsHC/2NuoTSyXkhqVT0y3QxgsbaY9u9ioi/s1PtixnG18q8U/05BvRJh6tnUvzVmi
	 MJiFXuov/NFeQLQe4wm//ut9x2CjmNdLCRBgfp8VPV31OVvqcJ8/UPgmR34GqV3Na6Rkn
	 3+wfeU4OWlVWgPUHUOahVWtRaiCoGl7sfOAtwktdd5x48lwSztRTPKZJ30CPPW1D4T+yB
	 Xb9ux641lctyHuzGDXQ8LLArl8vKg1DJet7nKkUNBkPP8r604lyap03XJD/aBt5su8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=BVEpU1HnU/adGos/r+T2/DE5ZK1zDIDIzf7YQ7TmSx5bzzQLkEgIRdPBNcZxsjHetNt/
	 a9OR231SrD2z/+F3+9M8C/g2Zq/U4BeToqscSXNotkhYUPhEZmGNoYX28uHo6AaKZFheQ
	 wHV5wJXfdPZMrNY8nhQ66GSiGkxG+Qpqatejd2pcbk1Yid2LwCNH1E9zqKBr3e2UzFMQK
	 xM9Kq/hupqy8TAI5+3ANviePM6ccsULcHF6t/6RvX62Rv648GW42PYx2+bJfnXLpYEe9m
	 xm2JZL7KHWs3bXqRPlD7+bLO82PzvIUQJ3ysDaAHyZ3nuidQZwGqe9HuB92ir0kVNbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SN3oe1s7;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F3C606A33A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F3C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SN3oe1s7
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c336eab8so9100032eec.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129416; x=1796734216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=SN3oe1s71A6CJcylipaUjdE1zREEbV3RdHodyJHgHbWs5QpiFCAMBc4PNS9NZ3+leG
         IBsO+Y4wLBdAKQQUGihBnC2XJoU6hL5wp3o0cNugn13HSrFr/tcfoILEO6j1wYiDjQfl
         rpCzlbqxwld1nr1cG9oJ/mZwl7XxSKlF3hPOFe+4ljWcgL5vJ0D91qS0ETbJnf9C5MF4
         YkgmsnoIMc77WdGCkdUWWB79WuksMRhiWZdJ4z9YalJciSkbSU2CGykEWQMF7hBVE0fm
         pcYBwlCewCYlFBa8gp0p6+pFsXKdlpgyHJRvDuJ3AEaoqy7rord72KydL3jY+XdRWFIX
         OE6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129416; x=1796734216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=RdjTlxsyuI8W1PYegKM197yXbUpprZ3j0L7iFKL0r8Wn+ZCNDhFkqUIcj62o0w8nsq
         BZJ1YLCX0W1oyGYrHroIwG//kWvQYcaL4PRxX6Bhf6mBxigXpskq7I7NkRccojHW8aw3
         cprbjhiRqnTbORCv6B59diKiXjuWpS9NHDttiRmlUp3hMT6Jhju5I2XnCbSKQ1nbNA3k
         zneH9+D9o8kkmoNtG1UGvE0N53dH8KKfJLvRNGlxN1A6YJ93uDDU8T9F5O3dJmh6OODV
         T8xqOv9qqv5q+oVCSXZshPLmnb7HCgly0w+L/Z88HwuaN1gZ2HNmsbQefzBQdpEHoT6L
         7PMA==
X-Forwarded-Encrypted: i=1; AL+hErHeYnOWhFzOvyDBLDmtkUpTrhrpgyreHEuDCQRtqe6UXcvjhWAkaR+JYzvgmW46lTINlr2FZ9QIMBbrEw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9qFRRruHuhyFbCrbVo0mnjove/65+fwNANJvGS2LiLr0YZqnec
	W+9rNi9Im6TpDtT/8PPcg99BayBVSSILlzvPMHtYnFqcd1WvYRIwg71t
X-Gm-Gg: AZFdTZdTTlcMfh1IQbM5Bx8NtqOlCvt0DJyiSzntJREUeUzMsPKg43wG5pRnB4RyISE
	OKpbDtUb8JF/uDNkJGwWnstmckRroK5zzrfznrpFgZjDzSzG5b5dgOfPLxZE581BwVPz76Ku8PA
	woB9/86B2EjwEjIF6t9V59iJILyq5ekXuK8Ri0LDdps/sZLPVnNDmVIXYv8kudeC1kaY129otsp
	OLBoGY9nCrmtcfGxwVK7SaTBpj04hCwDM0xT4taAX9LpoW463gMmAn3bW7SsodCU3JEtGM+4w1S
	9YbWYTZrqOPDMns3EuEevwr2f8aAq2SOTNCa/fGfCzhu3wBTOwq8ee5Whg+ZPJy8Lryu9Tod9aE
	8J9u5Qq92bBd+dTGY+9w8jXba1WwfxRnrsGzkWzFZ807fm/CwLXq+I/QRc7LTmiivin2g+IkpvO
	4KkD5uLl4vQNk5S8JMzVfbq9qx2iaT7kWSTDqGONnLKshKdCMotcxf+02zHBXDD+KAmPWEwQeoj
	YDjm6gpfZ0w694hQwiBUz+1GRXYiYCst9zjIy/T60Wiiqk1k4FBGqBnR1IPlhfLGQvSEtNucC2a
	zbLczu8iCs7BTaaxU/SvefsduuATS5SI9dVIRZCwjnk2lOuDquUO+l274YsMtL5L+13G4bHEqA=
	=
X-Received: by 2002:a05:7301:dd8e:b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-3866c8ebd4bmr34944333eec.12.1796129415913;
        Tue, 01 Dec 2026 04:50:15 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm35338231eec.27.2026.12.01.04.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:50:15 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: johannes@sipsolutions.net,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: aoa: Fix codec unregister handling
Date: Tue,  1 Dec 2026 12:49:53 +0000
Message-ID: <20261201124953.3129-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <8733sh1lk4.wl-tiwai@suse.de>
References: <8733sh1lk4.wl-tiwai@suse.de>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj
