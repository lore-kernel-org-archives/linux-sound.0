Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195108;
	b=wUdQT0yeeVfvGWKSAz/OranUd3KSb0XKG6eVL/xcPKeaG7Qlpv9b1CAPpAJ0Js+VAwt7
	 9EYCLIlgBjNShs1IIaDUEkbqt+eDPIpsj0GoAE0p3IlWtBcVP6O8wxJa7SR5YBwXexzgB
	 jzSwv4Q/1CePnLB+tZSc9rTaBhoYzbp9ciklzxBUPcfDeARw581/AgaNP6BhLleRysQVy
	 6zqzcTxGuZSWijsGW4XnygalYYt6PG4TBJj8Ackfs72qh7Uo2+Ft6exRoDkEIN8Te7WVg
	 MtlurHqj5sPAuNu8NtVSqBONkugh5Sp6ktgq+SNoPVN+XwXPr1ZPL7mEiC7owrAepTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QjbEG83tHd3y7SY3FnM56spm0rNDDceXEVoeSN7XZdE=;
	b=vDQM9erdwxiiHyqzQYF+t8NKGQkVutOkBwBIY9XDZmcGNV1CqIHruOVgnvEwqYWAU7xo
	 ec9duJUJimkQ9EednFi0WWVDNzqgJdww846x6sBUzltPg824VxEB33nCI+I2C7i+ri02E
	 5coo41OeZ5EgAQf2xvSWIcGelpn94fX1GDZ/j6ZcpM8dEp8TWJaNfSj2WbG7mUEgAK23w
	 YC1IF6iPHKZVbH+AHJfJuPQrcIgZkGpRRF1LvHZxvv4O8lDQgM+hT2bgLhjxlNn7EzNuE
	 FWGCx71Iubx7hE6vAfSDVN8tdVym/jfuH9fzdzgtyMoSPyOmt6j6FKtGVT5q81suQVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a8HK/MIm";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B630606A334
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 07:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B630606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8HK/MIm
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so19586052c88.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 23:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195107; x=1796799907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QjbEG83tHd3y7SY3FnM56spm0rNDDceXEVoeSN7XZdE=;
        b=a8HK/MImnssW5Zm1D4FfUUAzD2cVfAlbsQWRU+llh0x63T+J28s1hO0bCEfmH3/OuB
         JEslyUgn/C/vnKLpZG40J2szUsoWtKoxckiPHKqpW6b8zaCDrlTCIM0HS2zcOP0nLpX6
         qH/zeHewu9NcAfKsxbmJcFJQyXnBt2/w7Kdek/w1NlHs5i1eN+aNWPWD+4fvYRwKp9aw
         hFoIxaWjp+9ceyjLDewsWL0W1rPvQL0hgCcIgKLyQPtUWiiZKjbS9YS3YczESIzeYv2a
         V8rW8nl1HEZe2G1PvM9a7uU7pSpvrt5+90QvFV8K5vAlSOoLYEI6U13ofuaXYdMidyBU
         CE3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195107; x=1796799907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QjbEG83tHd3y7SY3FnM56spm0rNDDceXEVoeSN7XZdE=;
        b=GVXtIInzfCLwo9aT0uHu0M04w0vDUH13pYCmxTVY+3MDDnoQ5lN9nckDUkLsqR4fij
         hV9aaWYLz5M3IlXdDGwA1rGlI2+mEaeiG9KnIknQYr6vBICvFFBCP53OlzLKNQAcfxZO
         MtwiNi/EuzJ5MNtqiD6xVkVa9mpEz/50ZPtDnyq4x80ErEvbd/Ex3ie8jgIK2w1MbNEI
         EWXxSH/5i7v30qxZKrl/MixabWhCyqzATGnkhohm2F9zktpW4ItmwMAPFvmVfDmS8f8T
         VXrlFEQWGUNmCbqYTQbz1qBNNeBVEE6U0YE1rdBB0E4nz5abSPqcZlDRxFhMgAOANOkM
         YuOg==
X-Forwarded-Encrypted: i=1; AL+hErEWkKJ/vSqANXqs72gtd6x67YIuxHxFfEsqOzRNllXalwLjt26vSk7NyBKeRQKroeo5BZave4sobABuRg==@vger.kernel.org
X-Gm-Message-State: APuU4Z93VCQ2fPiP4i7akYC2SywoxzMs5e3l4si7Q5mkelJXCXTJHETf
	XWHIUCVp3hRto7uFdeAlhpew+ZNsdfdxCUadZW/Hmauk8lWqssRXw0kP
X-Gm-Gg: AZFdTZejAKp0H4TBBOBdjrlxiSXz4N1azy0qQonajSDVqcX3Pr8cDXV2abb7/xHTDMW
	M4eEeST6lHKPDpMX+YQQ8drIvQ916cJH7YoIhe5zBT28SY9KoCXg4Ikr5NwpZq7NIiomBvLeji5
	CTFI1MRGWS6O0uthMZ0FJKWJjWBi4Pns5mfsuCtxtNvUlxHOit0QtoSevO8UROsTeyoKOZ1Yi/j
	ym77Abnq48SRrxBXiaf4YA4hMaayqrINWcVuDL8afXPpXfe3BG+ZH4/T08V43QTrRMBB1ksRLns
	XdVO545QEjJMvkRWY7ukQaETsDiv87R3EnnPvw557EFaLGDZT7RuiWolH9S9DgRWuVRBOjUSeaf
	waavJ7Lp6iaxweeI5mQsgDTPFARUg9FGlu7B+Ovg6sy9eT3xoKtNz20GSe9nYw8XAiUwcQfO/6g
	QJWtpP/3yy+fp5uKiSK1seFRBLLgjBVrEXXrSqERXPTxMN8Qz3WUCFhENoxvVnrtiZxyE8y+l8a
	01lqhndP84lhlz/5i1nvxA4/ouOiMUIR4mAMNOetViqhpVMJeQZFLUqe1yxoAKicD+RZ0EshnRj
	dPqltmpvaURfj6AxpNhExalu3fToL8Hi4bANUe7Psa3dQuA8NU9frQwDyVhoyGeZt+UJdAG0Obc
	=
X-Received: by 2002:a05:701b:450f:10b0:1b5:22fb:848d with SMTP id a92af1059eb24-1b56f87ae7cmr30467839c88.16.1796195107161;
        Tue, 01 Dec 2026 23:05:07 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm89425931c88.1.2026.12.01.23.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:05:06 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Clemens Ladisch <clemens@ladisch.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 4/4] ALSA: oxfw: bound the current format entries to the response length
Date: Wed,  2 Dec 2026 15:04:52 +0800
Message-Id: <20261202070452.732525-5-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202070452.732525-1-maoyixie.tju@gmail.com>
References: <20261202070452.732525-1-maoyixie.tju@gmail.com>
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

snd_oxfw_stream_get_current_formation() reads the current format from
the unit into a new 512-byte buffer and parses it. A count of 254 or
255 in format[4] can read past that buffer. This response is not
cached, so the check at discovery does not cover it.

Return -EIO when the entries do not fit into the response.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 3c96101f1900 ("ALSA: oxfw: Add proc interface for debugging purpose")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v3: New.

 sound/firewire/oxfw/oxfw-stream.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/firewire/oxfw/oxfw-stream.c b/sound/firewire/oxfw/oxfw-stream.c
index 858f4b8a4656..40f0267cd1d6 100644
--- a/sound/firewire/oxfw/oxfw-stream.c
+++ b/sound/firewire/oxfw/oxfw-stream.c
@@ -501,7 +501,7 @@ int snd_oxfw_stream_get_current_formation(struct snd_oxfw *oxfw,
 
 		err = avc_stream_get_format_single(oxfw->unit, dir, 0, format, &len);
 		if (err >= 0) {
-			if (len < 3)
+			if (len < 5 || len < 5 + format[4] * 2)
 				err = -EIO;
 			else
 				err = snd_oxfw_stream_parse_format(format, formation);
-- 
2.34.1

