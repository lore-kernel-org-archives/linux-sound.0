Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323153;
	b=14dIZhW7mjqSxPsTgkKM+jNVXbpDQ3DVeIZQjK4cCt48Zos8JB65UkfhRoov4Zg/uBFf
	 ChDpTnDBIa/R+vmbQr3kYHH5mUwBeN1jMmzdUQZlQttToH2lc1wghifU/kwdjhRABfOTn
	 O5fqW6e0cHqHtcwiD8aBPt6L0U/OOEDJDfwQAe7xREW/gKm5e6TCCWd8aWQ+XAD/hkW4B
	 MsLdmqSnyrJAQ+tJf58uPL7vj7ZCczP4cWwhZJhM2zMG9HIy3+vlXyIECGq3JYOrTx50Q
	 D6H5QsLSw7O8a7FpFTFo3pEqlzKtqHc2x/GQJ2do8Mb1WoH1aHtMncsEDdJO3kv2LPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=uf1pGc3tQi/fNFokuhf5B1bpZUNjIr5Xswfaw6qQ0O0VKKEmmovt2DJSX1byLUkdlKHz
	 0qsdNOt+VD/pKgYedinV8KuBZ6pUKWzndWJk5cwZcbmt+ddAtZrqwI5+zpsKbCkSVy2Ig
	 JTSC1xi8HeoLnfkGTxr4eKFl1BPbVxsv4szcD+a4wik3a7XYz8iCXKdSleH7L2jKQX9Fi
	 AvAaNAvShvm4rC0ohMVByq77Lh1dL8MIIDDmoSBFQHw5FDztxkTBrwmGqzUiHH+52OUCL
	 TE7zXIySfdQdiDNntXdj1X2CKHW/UyRNLqjJPwV2lAaEH7hyO7rnRg3xRjKIBmo5rhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCloROSR;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2E1606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 18:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A2E1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCloROSR
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f9938cso116395c88.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 10:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323152; x=1796927952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=PCloROSRVcyoveT9wudF0M5h4vavPYAcLWjAKj0cY/TQj1CNHhogc+9jEjov4zavWc
         XRSou+PDzNvDYx7yEtsrFhVL9O1E2aLUJej9ejLUKSKF3vd53Hy8vhkJgxIeo2T//dY7
         Lpijeirp+s3cnHrsLrbqGhrkVVhII7f3yTSR0dLvNzJAV/taQhVMgWcBj/t5OpTlBw1K
         jrF3p75TkQcEIDtAd5Jj9M5VoJ5p05Awdypazvj3pa94p3kIHQ8DFQ0TlMQ3IvXI7vGo
         jb+oRQXCLaexYe85uBiX6ANRstSBeI8ADNa9e8j4xxGwUitQV9j5EsXN2OTRv7pH+LoJ
         V0NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323152; x=1796927952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=pxlZvHNP5jdYbw2Cia+oHzEucrC63ZJO0+w21OnaqX14nJ5KMvIQQrMncr6o2Ki/h3
         s7JYeffaYTW2vtKLDEdo1WvSNf/lUYgvD6yYAGYhc6+g9NgMOUIeYSTQ6RggoZXIY6+w
         NB63OHcZVVKaMQC/r5FQX5QkuaISbrYOLzOON/7Jgr1GUYA6Xi2BRwQO+7qmKWkeP7aT
         t6lQrFIwCeeHyLhUXexp4rXCDX+mC8r6I8sMJeiOLhGDkQR50qlAiIj5gG3/uC7eJxNY
         7y4Nietwr4YHVKTrPQNeZULE42Uoej+5bG9ja8bQ1CZXPr4cAZmzOfTiie+GAiiUhJv4
         /BTQ==
X-Forwarded-Encrypted: i=1; AL+hErGB5Jy1UEQ5FRMymRGyj5QbdFTVg8karySIoWUbsW3resdArbM7rdI6tWZ965dqtxxycSmcaWp7CeJFmw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8R2KWXFWtPAyTeG1RBLJg0pNlSqfLzw20m5e4WbLjLHhj5vyW8
	MT6ADymbmdqvpvW0ulSxq31MPc7namUxTfyTJhU+T1pV82TXOVhQ83MHfdm6UA==
X-Gm-Gg: AZFdTZeUTNrChZBdzdwEbBhHqB/gmo3920kRh6UlxaMRoixdvoAhhfIz6g/whxM9IFB
	ncRDyiuXlV9B6ll9RcyY0WCawe97fXcKgQinbDUReZjmwdy+wjCBinEx7OOuZOQ55hPUyglNXFE
	GChX333CLvzzZUi6QFK+B/Qic4Pt8S2i+Gb/ieMy3ZcLdlJrcnNquW37KpcBVVZ9U+ova2wS1jJ
	4wNlVYziEyXMcWOfpvuBEJg2YRGlcwhSltfOCPD9B1Dv+NuDKSQSaar0X2E+wW9pGXmJ9mSMQu3
	9dOU/gIFnpozpef/gb6gyjJrDjjX8yV2c2j1vKJRCWNk10E3Psnxv1/H0lNAUZSPLgzp+ur9Ln5
	0WSD4caiTBqWr1ayXzrgyScWkjNfJJmKuUHJ7Tjvb+BzgPUh6o553P3OHh0RFj9xUawyl5K3rDo
	cRzGl0tr5XQ4kQhB9i+ao7c5uCZCA2BO5TxA4gaei6OQpzi3zCMPAjMjbyvlEAOph3pi+Elj0+r
	5PWMhaK+Oc8G7pIQeM4Pe1SGnP/IDMh8g/9oID15TU8drRDmWAiEccoRizxDlGIIq4F/K4NQmkp
	x8MCAoKghPOs9NnWDoLyA0E2vpyGrIW9sWhykblH5Z7UWwdptckN
X-Received: by 2002:a05:7301:160c:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38571419d38mr39687603eec.32.1796323151561;
        Thu, 03 Dec 2026 10:39:11 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm139119133eec.14.2026.12.03.10.39.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:39:11 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: hda: cix-ipbloq: Fix shortname truncation warning
Date: Thu,  3 Dec 2026 18:38:48 +0000
Message-ID: <20261203183848.6205-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <878q27wtn9.wl-tiwai@suse.de>
References: <878q27wtn9.wl-tiwai@suse.de>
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
