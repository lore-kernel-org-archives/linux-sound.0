Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473026;
	b=VWAaAXFta6X35YPmEuXg8rCrIreDDnOLzpHhiV7+nAIAOPveyoTh0h+OZmyRNwWDACcV
	 wYQhFEZGSqOYdt4L7XlyLMa6itxAaIv5pBYvuFSKUyLOYJduY7aFGiE0kDctORfJdfMaQ
	 trgVpf6XJJCrXt/MgyGngeFbrMsSPcUBgha9+ZnKQelAW9h4OwOUe3pWNPO7GGTfBHwmM
	 OyE3EmZvGd7U34PdP/k/ezkSQ3YJoeWMUJi9HgzINOvRguVCj1qC5TZOT0FVXy+Z4wlEc
	 h73F84YFqFHbs+W/ipEnNaAJ0jH+I12P999iosXEYFhXDAmH/5pdxKEYDyJi7Y/KStQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f1ZXAfybsr8Fiv58faaUpY1fV7nr0IymiTbeLLHYgwk=;
	b=PxylrkwqVuWeu8w6rR0uwY2ufU4cJJqgV2hxwaOxUwlBllAZPQv9YRXEo9McWaCLB0RM
	 bxH72s13dcH2lB14oL9zMrwLtoArBSv6ePZ5dz5RB16Jb1LxG2vuueI3+Ftn6LtpVVH1p
	 kDk+XvQx+RO57sqKtPsUhGZ4scVc+0zbvNtwpraXymS6ISUqy5tIpAhtj1pFcpVyTx8PI
	 us/y4kBD7GKJbSdUacb/aL4ZA+UUi97FEUhHF8apUkFb6JWGLGAXdas7EBk6iqZa4eqAR
	 8FYg6c71Pw2Y7MvIUjt/RZLmEf83PdBOS3LQUBKMsLAkoAfZ3QAtP00QsGcxvX2+4cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtRI5697;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99E8606A330
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 12:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D99E8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtRI5697
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38190551625so2189850eec.1
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 04:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796473025; x=1797077825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1ZXAfybsr8Fiv58faaUpY1fV7nr0IymiTbeLLHYgwk=;
        b=JtRI5697uNtERDsPh75OFSoQVPipipcXgUlihrHHZ8IWP5ry4ISvsbQQkajO0eyMDJ
         vg9LB4zzTtqwvIQHlNwbBqchd4e6IBsPKj216/QrGvtM5K+i5rqRZPH67yRrm6wXGl6c
         vqbSpIrS+gpdupltmkww1NWgrgP5A4nEnD256kA52tdkBPZgLZp0WbHwMl11Or9lZsu/
         s2n5ysLcI5dmafkGliQXCnRrsJao1KHQ6GqMNp7g4bPh1MWk+DyXqglA/d7dMEHzLQjK
         /PywT3aTNGSMLA+diQlAYfrL4Ley0EwQrHTAIhkuIMfZaWSXNk6DTu9pPqAuCwabk2x9
         ltng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796473025; x=1797077825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f1ZXAfybsr8Fiv58faaUpY1fV7nr0IymiTbeLLHYgwk=;
        b=F4UKtcH0Sb+OyYi+30CSNDTHW3dUviDao9rlNSsnmwuW1UTJbVrFuE2P78A9fqGH8a
         7TKfNUs3sLgtXZcCWDSVqUCJmommqIaICmdJ6cc1zo54pt2Kpb09pe4SNd2u4LCvG//Y
         vF3GhQCsVrJrzLpI+46MUeY0WU1/lOw3Lk6+XnxwyAfWiYryWYoqxqRH3Gqo42Z5FRzp
         up8Xk4ftWNnSz30ZEmC5O0TVF2NPBOMoBtX0IXFD5pDa+5Te7QbNpnqMuxfPcBkqA8Bw
         0FjBTpFvjQavGR0dTeeZjVx/p9eks72/ynwxPOnLL8wRqka1WVDxdGOV7vvgXbRZxOtE
         d1PQ==
X-Forwarded-Encrypted: i=1; AL+hErEe3IB5ZWpPXs3xI/htoLm2jCs+k0y6XgsEloipVajuRupSxFsFfnd6RKsNbsaK/3srl6JqOzwh4Ev4dA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBt6A9JEJWs4zI+FgJZ6swec5KA0p60v+eNTfcnOcpcX27UCHn
	JpueON6HjApMxpuABx0nIPVfsaGwUeUn+9C2wJ6/IKE5bDPVqtf+FCfb
X-Gm-Gg: AZFdTZdMDJ9RNbhpqs0t0F+4PwqjcEmPERtwVNXqUuQN1WCvHOda/MNJh2HbzNjM2Bt
	+QkcLEJdnZkiXc+/FvONa43PGMyTLSSz01LuDIOxAIaKGuY+w27+RoEw+8abGSjOoI6W04npKoS
	mk7c93VrW9Ybf9lLih49pzYytLUmcko913A1iQeR/Ha5/XrLsk0RPePOREiHMtCroEXXZ2YKjj3
	MrFrNyNuTOPfBrHuHuZofdy3PQBv1HxSl71Cs7FA49LTfIUAgPXWFVZuZTdtWb7n3nFA4khBld1
	y8qWKJsxJ58+KlHQxorZxu4B0GkFUbWQrHjZEzkf8+1qAqgJBlSWVJrSeW3xmXfzNgWSnrNlJoi
	EiJzB2oVMvldSaYOtgfrOY6yC/Hp1emhoslLiOven9O+SROZOQKKB9IA7m5zWhkDW69un7gLpMR
	vIntvxqaLuRHt5jcFmk3RBnNDDWlTEzl/PNPpWedmFRQwuAZvE/VfIeA04BSLWz4opeb9tkfTkV
	QIz1/dzwir5OSpUCgtVL/nmHVSsFUNgSRj1OGScF3geNNtb3QLy7VWpN0iW2A/ZjxNbLbPT3WTy
	i2uEnRdvyoL2MLoj7yK6f9bo2aizkAGDBofyVE4hA7I7AfN1QdyO+j0Cyro5PePaJ/8p2Z9r
X-Received: by 2002:a05:7301:1402:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-387521c9ec2mr5038994eec.26.1796473024917;
        Sat, 05 Dec 2026 04:17:04 -0800 (PST)
Received: from localhost.localdomain ([103.178.204.68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm17633415eec.29.2026.12.05.04.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:17:04 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda: Fix PCI connectivity check for parent buses
Date: Sat,  5 Dec 2026 12:16:39 +0000
Message-ID: <20261205121639.2679-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205114349.4074-1-sreekuttan2156239@gmail.com>
References: <20261205114349.4074-1-sreekuttan2156239@gmail.com>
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

Thanks for the review. You're right.

Sashiko AI pointed out an issue in my patch. 
The original NULL check order is needed for 
Intel Arrow Lake systems.

Moving the NULL check before the bus comparison 
could break display audio support.

I'll withdraw my patch and keep the original code.

Special thanks to Sashiko AI for catching this issue, and 
thanks to the maintainers and everyone following this patch.

Best regards,
Sreeraj
