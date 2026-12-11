Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962187;
	b=O3hypE+4CVKMwenYWfTozpSUHWGBmUvcbpaZZFG1iQmZqINhr85UOOGw/gPjityVjgnB
	 WnL1IkhQDb6FUrT68Ve9Wl5bp+zLrZ8RRFqEQnnycxy5tvLGxvIr5X/UiFdkhx7B86Z/j
	 +68sUFINdaWzhh3UOmDFcsJxEDooemBAuWpPygVktf2FLZk7w0Cn8hwGDNFUtT/K7qvWg
	 EqwxTbhVIwK5Y6GPew8FcGziPReSfZtTy+U93RJ2y2c0fZqLoMYiYzK5ZLXyvJic0fEuZ
	 Y/H2UhxX9vhlMp52LScahklCH0imz8dVeUkLOffkJe9bRX6lVsGcEnVvnGgDwWaFDUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G+15RcpF5fuJcQC66HAg9YYkftvxjRaQOo5958Rgecc=;
	b=UcAMMA8Bdt3kRKNB/VIn36I69Hz1SGuWORvoB93pw5IkLybqLCHkIvFYJ4kuViMxjNnj
	 r52kGAa1//DGNqIcchEP6N4HRdPFvr7iafS+NfQdkLLevUW6KpvXrnt2rDQSL60X21+al
	 w0OKx9Zk7LIKGNMlyKXw6C4zJUFTW6gm1+sUFWESIX1XRyFKeGWsLWgU8vfvCREvmgPLp
	 PlLf+cUSmd+eiHP6v4coR6NQqRKiX/pFzOf2IuKVZJ9T5PZ5VvOgdQ4eeZWJaK/VrS/rQ
	 FPHHde34hxzclshSEDFsUmLVA9wqf/1NOvI0t2krSSM/cUbRZT1JDx/7sQ6EZpBbqEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9UlVGas;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D733E606A32D
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 04:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D733E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9UlVGas
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f0440f49f4so5652355ad.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 20:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796962186; x=1797566986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+15RcpF5fuJcQC66HAg9YYkftvxjRaQOo5958Rgecc=;
        b=o9UlVGas9CIxNUy4TzY1NZ+QQie4JFk3kzGg07FPoNJPuBPJ1XW5/i9dzKRPmB0mC8
         1QTsLyJmMbc51uu12jSadZl5oqJ2EAHfOcEj0KIWSNNXA4UYhgpZQ/e9USSEdnCYTXgN
         XuawxjdmfaKyn3Lsk4XjPH4ZK4YIVRCjQdWN5mgXTwTYr2GUgJS00+GiMtP5bXo128xt
         +PpQnmVplCKLkmEETh6ERF6MQy1NFCUvLdrmq5gUP0agrxyOuD3TiSECJ42IbeIg1oxf
         pQM1BVI3c3pGLP76qWJ/BK8fi70ewjFXRZwdR1t0r/AcGj0NKSi7ANReyb1xB9xOJ4rZ
         ABWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962186; x=1797566986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+15RcpF5fuJcQC66HAg9YYkftvxjRaQOo5958Rgecc=;
        b=t3Fsz5MQhyiNOPDM3CxynMa/e2UBQ5zvcgp4JTZ0DrBJkZ9PZjA87p69GJLL4Y0mFe
         6GuCUTXHFcRnqSpQwYdMGRRlwzsqJPQ4/WvAl14UEVPxe/SICoUSaahzfdwZkn0QRwMV
         vySPZwZkHmfroyWXISq3DriCM5YnGGOtu3lvJVvWvaqNXAyhyRyr55UD98gr2bZ7VVH0
         0sRheJzkphqpKuc83IUBVmq9Ftp5q/1QIfW1lx/O8pN1mCT5pkATt2NHT8A8QJFdq1eb
         FWNO9WKcq75OdQNrfLQVeMPMl1fHPzzwQgkwA6H94nxZdSq6AxVLJ+eqFcqQI6CM2d13
         Hszg==
X-Forwarded-Encrypted: i=1; AL+hErHB10d0W32UuBR7RwiNl979SudXr0AvlJE87EXxiLyXF0XlbJm/oZGZBVgaBx5ibuRFUCg/WkMoVkvq7Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8mFTNo89O07nbtEdkyzCDDmfhUeSFP7RPxZnwHAnt6Jd0+NevA
	chvhYQCq+bfNo7OFrB5hAzR2xFi08WO60Mw4S3CEBy2TFAeRGH2wu0IQaJLXJV8Frdo=
X-Gm-Gg: AZFdTZfIw8ifhbeMC4nsPTkAFfWlSD+qyV5adHyMj+1hGxTHKj4fpsiioSpU/nrbXIB
	PrmDkIcQgGOxe5WD81v7IOq6BGWEG22eHEMcFtGMQz4O7Sd44JSLq+NN+qIOBYfl7yLE/qBUWMb
	RyaY1ZYUM1GABqCdmP30BAUMjOvARQ5ZifW59vxNrRAQJFuujhMNgBtejGVHVaJ8OguqA4EM+fr
	QgruLOTARNLCnca+GMHTsU0dxV6TyAH0LdiT4e0gZA5TRwOGLSSnBZ/fug2XpLkKd09MyWU08xh
	DFAsAYztfH3ZcKGH2YZYnVB6LTSGdBb+LVxxhf7SYoLxuDTHDAH3gDAxsTKOsZUgEPb/NFnhjqN
	+XgT4F4O+Z47F69PsQcfAlzjAKSWdDYfewpaqgg/DKnlvBvQB6Izbauv4aVg5ulgWrx3XK7C9K6
	fr0SLqa0UlxVMJykjHoGFbQ9QtFkn/Y/9LOFTGhnswyJI327PNCNEwACcNZzodCObRY2EGlNW/T
	wNkEd/qDbc+O8W5IUz5Cf5UWFXa2yr47FcdmuuXQRW86LzLRiI+t0MkmXSUpFArSLrlTsgxGqgW
	eaJ7akc3igSIwkvMZtJKDqL1E/u9pWJr2JAFCqWuomfClHCzULyNKFgP4NQ9iJC+kpQs9ASDlF2
	OsDe2LocQ7Nz/S6NGzn45gO6YyBvzxn+daJPEs7li33gD0r2OUbiUj+alKehCuUC3k/Nxg93+oM
	s=
X-Received: by 2002:a05:6a21:3285:b0:3e2:278c:297a with SMTP id adf61e73a8af0-41f2ea8202fmr1500874637.6.1796962186218;
        Thu, 10 Dec 2026 20:09:46 -0800 (PST)
Received: from localhost.localdomain ([2001:d08:c2:ead1:bb8d:b848:d7b6:f391])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca7ea6sm545534a12.25.2026.12.10.20.09.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:09:45 -0800 (PST)
From: Isaac Furqan <isaacfurqan27@gmail.com>
To: Diogo Sousa <diogogsousa@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Mario Limonciello <superm1@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	David Glushkov <david.glushkov@sntiq.com>,
	linux-pci@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: Disable async suspend for AMD rev 0x62 ACP and HD Audio
Date: Fri, 11 Dec 2026 12:09:35 +0800
Message-ID: <20261211040935.8840-1-isaacfurqan27@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261016135042.44914-1-diogogsousa@gmail.com>
References: <20261016135042.44914-1-diogogsousa@gmail.com>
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

On Fri, 16 Oct 2026 14:50:35 +0100, Diogo Sousa wrote:
> Disable async suspend for both functions, so that the PM core never
> suspends or resumes them at the same time.

Same failure on an HP OMEN 16-ap0xxx (Ryzen 9 8945HX, board 8E35,
ACP 1022:15e2 rev 62 at 07:00.5, HDA 1022:15e3 at 07:00.6, Realtek
ALC245 codec, s2idle only), CachyOS 7.3.8, pm_async=1:

  BIOS F.06, without the patch:  16/16 resumes broke HD Audio
                                 (CORB reset timeout#2, CORBRP = 65535)
  BIOS F.06, with the patch:     0/7 resumes broke it (5 manual, 2 idle
                                 auto-suspends, one of them overnight);
                                 the quirk message is printed for both
                                 functions
  BIOS F.13, without the patch:  3/3 resumes broke it
  BIOS F.13, with the patch:     0/3 resumes broke it

On Mario's BIOS question: F.13 (2026-05-22) is the latest BIOS HP offers
for this model and it doesn't fix it either, so that's a third vendor
on its latest firmware. The patch fixes it on both BIOS versions.

Tested-by: Isaac Furqan <isaacfurqan27@gmail.com>
