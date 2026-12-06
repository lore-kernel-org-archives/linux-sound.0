Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562411;
	b=an2jF2aZKN0TRFMi5mLSE470CjSxb3Zbiy7Luh0pF9p9AtUTJofzaVgl2SfpoolKp3ia
	 IDga8AW/pbgevY4Q4DPBR9TzscVz0GfUhoG0aJxtkl0dYmllxlFt22e7QO5WG6juiYxLd
	 feXPffdZFRExxVlp1veJuCKNMSHirwHJL1FAXXIYtwl9Ad15D/K+b6uco7P8CwuLopXw1
	 5JKM91soxjELKx6KaFGna/J5nWaPTion+mdRrHDpcb1PUWRr35LlUvvS6/GULum6987EF
	 btd2I/6O0++nhExUcf8AJ+Koi9ro6GNGDDK1YSHpRC3R0me+1Ud6FVxEK26n697Q3gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=07iHpwI/eZvKAZKXNLeqjZthUmSrl/d1V/qYKmtlIcXzrgFQTlP32fYyIuj02gb9bngu
	 tiLWryChg/HuOKGn/Rr4FNSNT1OlHxmf2xy18U/d+aPzsuasYFyvCCx/24u962k+z70kq
	 JNGqLgrt1vqOjmeYeyBU2OAfY44gw4ZGUGZ59jYFVkcxaxu/ywKelzTl9q9TmrUDA4v1s
	 J1HqX6eg8A5k7YrIazFDvlM+bn2eyAxyYxE+CRmV0ZwfxuxiuGhb1UMNgt334sDLxeu50
	 g86wggsjwPLlAISxHGMbUhcfk3nGtaYdDEXz3Ak869vaAYWoOjz37QWH9aUUrZKIKsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Eu8r8jW;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1420D606A330
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 13:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1420D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Eu8r8jW
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso5694976c88.0
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 05:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562410; x=1797167210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=0Eu8r8jWJINtzANlUCgiGZSoRBtMg8LCr+OLzCLn5WpTERdFxUAQjw4aCUoXqq1bZO
         JYLzBC7H9FwSZXYdXyoytXgs16jwbOd2keUcdd8ovOi4YBV+FDoQy0Mk7uKBNBUTujN+
         dl7ihc9CxRRycOIgdYVscjuwVyxkL5elwH2YhnQu2+VNTlx//hDN0R962oLPNKfDDzsf
         0q0UjVc4e2qvB6Xk/mO4ArRcUCL1YqZ5xEyFUc6ETVv377k7OOBQMGCYFoNUYMG3AJba
         2lcq/SHg+WXmG6tjQxcgW5ZbOTJN1x+qsKjcMmbz0P/E9QSABiUSsBxXRTsD1UVEcpdZ
         4PVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562410; x=1797167210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=ojsYrk/rhopx8bhWXSqgotYshIl2rn1LfYp8NQ97JZPalJhZqIuSum0czrMGuNPsQq
         mnUNcU379C99907xMsAQzeHEEt+mR1gcN87hPbVYgCn+j+f6qgTzTwERkwaQsr//JrCh
         t9TNMvPT47062xd6ZXDdNIM7qOdcyRwj+KoVzRmshAi/dn4KxuefNdcmHAT/m+JfTP1u
         0UxtMkH9c10Efgu5tIWf47ACrGkeq8uT0h9mikTxnljYH6qJasRdW/0+lYstS+OU1wCv
         QdYghosv94BOei5sLofhO5qXPqdJ4ke2KcJf9dZw29FczeBNg+v/fTxK2YC/b8udcNPf
         e28A==
X-Forwarded-Encrypted: i=1; AL+hErFKEtAKDeIQuclJvm2/HJ05otgysYdS9s2ewNXI8iYdEOBdRDkSuMtqSW/x+rSUgQNcJDucYhjon7uOGg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9c9MIa5WimnW3hHnNF3BZ/L5XF1y9yUBaXcvoUBCRGliWfuo6v
	L5RpGNbnO6NsZmXnOV3d5cvDJwP8G5sjEAfEPKoLgeQaaFrGXSK0mp/p
X-Gm-Gg: AZFdTZcwunfpCefEWwOLxtR9B9p2E7j0t1itQaSfPhZ0jTRhOoLnoe/skBHUtbrAroN
	b//BNNNEbT1aMG0HJ04uTEZUcKjmjCEg76TrF2EgoEcCU0MIgRtv3Fbn+XjLWfMj/SLlP6A5z46
	VZNlJb1oivjLrY4doorOX2a3zcfIGtaZJE734hYQTLwGs4ADR+qVY36QKYbbZPjBStEb4jev8C8
	3oBIZ6mmOwO/sT1grbVLIv104IMgv/cOtOHR7ARbEvM2y2N1GonXmoMvE60HO8O+cI01H3X1fkl
	uvQHlumgAbHbX3p1GqsnRxta3axihkO/Eh7jaVH+NMCOpgBJeb4P5FYjYCo7NjknR+MBLyDMMH0
	ZnU1SD96VEBT9hKZSJCrflsqKnADltAXN352m4V9eMk/6tZKQASZ3jucBKHPO6eU9wZ02oeLkFG
	DbCeBB3ZXGf2/GZp/R3GjHS3yS0Dpr3RKMx+Mg2nASvnNJjf/THx6O4jipeBa4NIOkiKWw9d0Ea
	UVF3Q3JxAjb3LjjajJBoE7z/d/4FQUpXO2otGmKdJWqfAkrghhYuZ+kkvSG8c4rOF1hhrHM93Za
	lOD9vFafwA38WIpN8t6q0pQtRGgrkVerPGjoKuAT4F4B2ulPTg==
X-Received: by 2002:a05:7022:b1e2:10b0:1b4:fa58:9d8 with SMTP id a92af1059eb24-1b5d70e3712mr7230593c88.20.1796562410167;
        Sun, 06 Dec 2026 05:06:50 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.80])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm28778261eec.29.2026.12.06.05.06.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:06:49 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: hda: intel: Validate master count before creating link mask
Date: Sun,  6 Dec 2026 13:06:24 +0000
Message-ID: <20261206130624.2648-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87a4mism1j.wl-tiwai@suse.de>
References: <87a4mism1j.wl-tiwai@suse.de>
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
