Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057114;
	b=fEPsKxlF83lNAPAYVU9yRzXYNviB5LwG68eGb3aBcgZA2rmGLp+7yPRIYCwiY0vWmaba
	 tkQ96mjPEdO1OxbaIBZZAQSE4NB3bm/ef/EIqgXFKrGwml0gkbtZQmp1kEPi5wXveQPc0
	 4m/4i9QjKcL8JuW8Zzv1Oo5MIDVwjiR209zAvP++J5yBvI6rz27NphtJ9pb/7GH0DBBds
	 a7gmRpdaJcEdr+3mxMUR4pxOY/XbAOcnW3sRWyknLRHjUmYGlPN1uN/jyDMQFFD6QvWzH
	 GELP3trfSU8H5l9J9zYDy/WBKmXdbXbg9qAiTkUTT8aPweWTJgcIMzPHw9a1zaVbTdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hQ//9IwUuWOcIPiSxr176KB/5VItism/U/3ORjyaSl0=;
	b=myVnt9HpJLGL70OSz2P8HrNW/94JuAaPMlH0wqKwyjXNwlgxepeM5jDGatm/xqvZQUEG
	 SGKJUHfdx6AosM+yPQEf2peomWZkDq18M60fn1iyKW9syZK56vDxx82MOW9AfQkl6+whZ
	 s5Lu9soH1jF7i8BmTUOf5EtwBA+OjkJhJJC4FV7kihnRrGkXK8GN6V/QNfQplyAFO81VE
	 8q404Nb9EjH/EPBn7hlTkYOntVtN0H1iVHp3CFZmm69PclO/KjgUgWe04LcBNZtbpyjq2
	 RmqwPWPYyZkpA9d4lIjW6JC+2qXtLwesRnFEd9/yqD46lLNoVdK7+QTB+G2vhtTpdCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPu6cZjv;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36046606A33D
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36046606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPu6cZjv
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4911df1e196so5728264fac.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057113; x=1796661913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQ//9IwUuWOcIPiSxr176KB/5VItism/U/3ORjyaSl0=;
        b=sPu6cZjvuX3EXM4K8LI2el1ZqyuwxVC5YWuaNhDwHx2DBjHu4TxahLvUAx/aWb2C9i
         D2Tw1MK2wjNl+h3TNoC1/F8G/6i8DLYaLx2r5Gx+ePS0QcjPRelTdEcYm+QedFULjytP
         e0PCg2hpXc+7v4wlcCw5WTkyKR2oVkfw7B/K165CmrfzoKFEzXTOlF2xCnZWOC6iHOuc
         YZGe1BPVQDPLkI+4fxf52ApSmJCQEWBhcBHEz/CHsp5sDLUWHtaAZyUMqKkiV/NWa7rz
         p8L6uLgDscgnsqJqEJZgn9j+Vtv3TD7sqaQFxvhZCUzDP7IgnwzKb5Au9GJw9z6kiyjY
         +Z+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057113; x=1796661913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hQ//9IwUuWOcIPiSxr176KB/5VItism/U/3ORjyaSl0=;
        b=neavXw/liTxQX7WU/AvwDfLjrgeqhTqG2eMW7ReLH6/Dkj9CSnJ8TFNpfezLrztNHT
         bt1g+YkVPRr2B6z/Id5xOXXfkWDRVCw16bvSYNv9BglRs/UWDzyCc+cqJUVSsZ53fg/Z
         5A2CHeqeyOoZLhLzHSznh/FlVYsQEkeM2K3PeijKgTdfugrB+r6U8s2qUUwyg2dQgSs1
         BUauLAqiEoWtpjHnv/Eb4WPq+lOWGaR5LLytqP5KIfhKRiQuJxYZi6d83NfLQH8rBhQY
         l+wUGPaD1Q1OdmzQcpMEvMxHcZgavZ1Zbz56d6Bl1BjpRLEYChfpN+xFbUaaj2HW/5J3
         zeGA==
X-Forwarded-Encrypted: i=1; AL+hErG6T+MRCaKEZQvc5K639WIpCQW8DS4EKbdOx+ONQ1VsqCxBY+TTjjSbmqhIZQ9LFq+GnEERjTGUL9mdAQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Gfv7OKSSrMPju/OJ1aFUdHyl1BYHk8lFTZS/is+TXfY5mR3jZ
	4eL8tWoli70RFxGUyU0hZQsQW/olbt8izimplq1CGdQ7yNLhMzUQtiI9
X-Gm-Gg: AZFdTZdOrER+qk4yCdedIcIguzVljOZDaCMLn/oHj+49qWbaRtI6QxwcuTGQWicqKva
	srmjOBssYlkvb2S1JXQBv27VDJMDjyX3PalTdTd9Z2NwA0NKIhUYOTS3Nr3AyyG3ngiIqXyB+K4
	FDOuu2Ni0XlLYa4UMdqGd3jgMf8QLWKh6d4uZB7rrC56nA3uwyjDdHsJo5+hN/2pfYUgucPK2oA
	QeIDazSyS7IsZlns8K+NK+phpkyE1DvmKU7QlAPX0aDTM0HFZ5TLYKUTU+gOGhuMKybDSmVJzBi
	TnhCA4+2GeuHqNJ6rL132z13SR6nXo6OPRFOoGveKqzzhg8mKtbP9uflMFIwoIzbfQMRfaaAvRb
	cg/E7IwdiSgV5Eoz94GzoYyF102MLvKY2yI43s4PKLhJ6j32vDpllzObf3Ata/9KIDZ5LK2Pfhi
	8zFK/7xEKwsrsRWbkZyf/WmXhc6MTBHZamZtLXDDhG7Cpn7bIaaMz/tDOm+4ZUs4bfQ0agskWP6
	PvHKOvwVmET1+8SQDcBATxFrYPmX7u9mtzO8q+14IFUGqWfHKHp4R/p9QNgxE89e3lJ1S48k+AE
	dWpO1MaVOjgLgJrpbUfc8umtFy6zCGLNuzloBvOPLE6qKA==
X-Received: by 2002:a05:6871:7584:b0:494:a2cf:8dce with SMTP id 586e51a60fabf-4c9f63d0e5dmr18161812fac.4.1796057112904;
        Mon, 30 Nov 2026 08:45:12 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:12 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 08/21] ALSA: mixer_audient: Add length check to USB transfer
Date: Mon, 30 Nov 2026 10:44:15 -0600
Message-ID: <20261130164428.2930348-9-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

Check USB control transfers not only for errors but also for expected
length and return -EIO in case of error.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 63714d00592c7..1f3744a7c10a7 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -244,9 +244,14 @@ static inline int snd_audient_get_cur(struct usb_mixer_interface *mixer,
 	const u16 value = U8_U8(sel, cidx);
 	const u16 index = U8_U8(unit, mixer->hostif->desc.bInterfaceNumber);
 
-	return snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
-			       UAC2_CS_CUR, AUDIENT_REQTYPE_GET,
-			       value, index, buf, len);
+	const int ret = snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
+					UAC2_CS_CUR, AUDIENT_REQTYPE_GET,
+					value, index, buf, len);
+
+	if ((ret >= 0) && (ret != len))
+		return -EIO;
+
+	return ret;
 }
 
 static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
@@ -258,9 +263,14 @@ static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
 	const u16 value = U8_U8(sel, cidx);
 	const u16 index = U8_U8(unit, mixer->hostif->desc.bInterfaceNumber);
 
-	return snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
-			       UAC2_CS_CUR, AUDIENT_REQTYPE_SET,
-			       value, index, buf, len);
+	const int ret = snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
+					UAC2_CS_CUR, AUDIENT_REQTYPE_SET,
+					value, index, buf, len);
+
+	if ((ret >= 0) && (ret != len))
+		return -EIO;
+
+	return ret;
 }
 
 
-- 
2.47.3

