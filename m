Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129318;
	b=qQIOBOuwQBWzUfIKuY19lJN41RkfAFeYqbMWuQmTDgC31q2H4jhyRwVi//Fw5OTanBcG
	 xSaQJRupKMI9k8hOmurfuBVWUyUivq6+r3BjvJl3gsphaKvkRATDknsIY4bS93xHsxFkZ
	 QYh7XdfTQ+awkCXRj7n3uP1VsYptS0nHn8prW64xjDE/qU3873qBPjVSoaTz+3bXX/CWF
	 ipzlio+nZR9gnu/JZw1n/aPqKI5aM+cQ6/kJTfQWcu4s1dxDHGr+jdqT6cye84rikZ29l
	 ujxVzHsPQGsGBBjTf4RbHWpqaqMBba7wo1jzRIfjabM7Xss02DEtOctn3E6QK558mYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=BHCD0JmZv0wnU/Zs5kdUh6PphiOw88ktc9Xrg3M491fDqca4PTo31QKHGnS56TLiAEMp
	 Sf6Ev/4hrwOOxyhyqJnOEo92GcB5s6s2Y0NoqJvD8w7V0AYjk0A147t7em5Ie3VWV2s83
	 eVuEHdsrwp9B+VXwddYFbiHl3oHMSwJ1RBk41BF6EPpmJ47ziwDdEJUB/7Z5jk+Y3112s
	 2NP4tbZ0lE67D6GySnOGURbsKD2BST0qpao+KI4gzbWctZCR90KCGkwUK1YcWMvMZyib7
	 wb05u+Mj8yOY4wkxfQLad5pUnxfbIfLXWk5LruzZJNMMLopKUHP9nNAQq8pm/jlKQHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKlVFk8+;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C56606CBA2
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C56606CBA2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKlVFk8+
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2af4c8d00so77311c88.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129317; x=1796734117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=LKlVFk8+OdxgjY5C/ZIRRm7SyjzNo6UJlad+IkztEdipRPxqxqO0r7ArpfFdhD2pRY
         7LIxW0u2p4XMOqVhZHIP6jL0gmsQKm5g9ZDdxIrjlZJU9/xJ1BhyPwaaiVG/h2JvsdrG
         s5DBngVpTJN/Z41ln+BcU1BDDXGQNBsQNVsvDYRYFXgQeTTpIp1i1S0ssI4yXj/A7obA
         cP7wCc2gXqbmesfxiwfYXG+AADEgi/Dd5vRjrKlArLdI2gS6BWDbvG/2/hZVR5sdJ27B
         kTe43VEfRMeslRixQ6RWsa6BTQ/4+l4WdwUgqHrEI2IVWi1UaO7rv7ifgFKRwS5+tJey
         VLgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129317; x=1796734117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=EBvjk5LeDhJOt+5NDYwdDvrk4rpD4oNCHJlGEfRk2Q3A+tkFClFmgY7LMRqWZ6DuUD
         1H5ieC7HHvsH0Ge/rB0cwefE7ZPJarN4E2HHJE+g8+vpY5C50ozAR4zyQH1KMxCMhhQG
         XZTnsphVIEAm59XEbAjJxsKvPVPVTQq7xeHsueFd/+Ivpb28DbfwkIPygWM7tw1Npprs
         tYy+vklZUsjG9B6LHauIr07c8JJ3plIbwkj92PiVhtO2ToyAn4sPysgyN3TTKBFt5L6e
         sjihYCT/3jc8eBUjsWOltPvzyInUqF1HMkOfCKWiTCdlD4ufZnvzqG7GLJhbtZCxwp01
         t6Dg==
X-Forwarded-Encrypted: i=1; AL+hErHC3mkjWOI+lzuMf1PXX909IBBNcoqyNRjzQvlRav0ooOFWpV+Hdf1ewPU18N9tWIO5pM1TVj8CCPZ7ew==@vger.kernel.org
X-Gm-Message-State: APuU4Z/3oOHyaBkrCrL25aKEoB+pgskZ6LLa43UbVacWdCyzw5ZI4oFp
	vPRoZOT0ikE+sabmX0ibYtVrNnViw0/AnHZSovMSZWM5ofQFXE3+r08Y
X-Gm-Gg: AZFdTZfFzk9s9t6o/hWlRnh1lieAgH23LjDzLPU5X6C2CJ6R6vGmkBPkcOGx5M8R7ZK
	ZbzQiJYepV2+CvhMdSrGPrtFKZvkyRfIR0O+oqM84EybmPYCpxG+t/PBgR8YfVnCD9sWl4zlURT
	1BPULj/896+OqauNGk8N1UxoIyzNS5BHCGNCJ2ML+lXREzms5nVgvG83IFzniQLgHQulp0xsTXW
	HYhC0pGibs56tGolrxAUU24zrMTSA0GTebdogcOVFL76ePwcLiSTmfqppTq0QDSbJ0iWhs+3VfR
	KsXdaiCGuUEc+Hi/r2zEP3Sib2Blkjdt8gbmUI5F+ZcxrmscCjeWR08WTKmlFtyTEmqwb2Rt4MQ
	er5FCegceeWC+7kVnUUfb3HATI+4B3p7xSVXn31u4jUF7uxmTTZtfQJ3GigUmIcqhp5jYonW4LZ
	7sy6e/LXHqsHLMADPqGqCb3YIINK24rd/dr0PCissOrZka+F4EnIdNAsB4LBsXqsTRq2tKNOf5W
	pJOlXEqApDfUB5eaBSt7dTK708IOc5J/ePoncjX/8HKHXGLzfUkUzfg7yQI5BvGD3mu965IJa4c
	cqMPzJrHKPJsNEoqmuA3rjof4ronIsjxdm4laiYTpr72kbODTmDG
X-Received: by 2002:a05:7022:38b:b0:1b5:2dce:1b6d with SMTP id a92af1059eb24-1b55689ab30mr45271573c88.17.1796129317551;
        Tue, 01 Dec 2026 04:48:37 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm95159076c88.13.2026.12.01.04.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:37 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: johannes@sipsolutions.net,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: aoa: Fix GPIO notification IRQ cleanup
Date: Tue,  1 Dec 2026 12:48:15 +0000
Message-ID: <20261201124815.3066-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87fqwh1lxz.wl-tiwai@suse.de>
References: <87fqwh1lxz.wl-tiwai@suse.de>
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
