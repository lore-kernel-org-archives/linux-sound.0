Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307360;
	b=frbx7Q6nyagp48QBQvF1QolA3ki3OhCgbf0MlMRsRjw/30lJSusgeHF4q09PQyHcLF5k
	 G+XnrgSd3AOrGcrwkDYuYu1xR8/2jee/bY1lPdih0GXRUyx3RWbNoCV9PpmSYEU+hqjIr
	 2hjrSgkG+aN05EdAmIVrVtGSNA2RXubcFLKZ6JRA4G1SHcMMADVSGBSC96yxs9xcAdcyE
	 H2Wyavg6hUJMa5HaSIarJgAkam+zACOrQu/s82ThzPQkEdY4O39GhEPy8sQrwXEaXCDsq
	 /KSijE0hRyHjDDVhyIe4VAw4Okh+HgmSsHL9DECmdFi2V7+1pQK6KTeEaD+DDU8pJeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aMz8scuMc7S2q1BpE41kYsZnAQvGT1dMKDJ3Ed4729k=;
	b=HR8o2Lry9eDmQaS5osZlBNl36PZCsACCk22C69byWqM9nCfybMcuMWz4FhQ99PN8xOby
	 9EstmM9HF6QdJtJ6wdircmBdldrLvlJVQvctMzQpfj4pvALWEb3mobZTMoUj8eZG5GRI2
	 BLlYRLF6Qv2pZpwn2rwV7LlNtXVL42kEPgp3XOxqQ0svq7qdHWqKeSMkojniWoXkUv7mR
	 ALZconPYx33vHcmFeo5KWt0HunkS4PgVWFqr9s921/KB1EZ1dXGFDxNVJcJc6WIuzNevf
	 MWXGohYDblcaycewRqrsMngVvXeB4zSRAzzlWv84TlEw6sVtdlOljsRes7LGVK275xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeyT4Jeo;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA7B606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 04:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeyT4Jeo
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-68081eb31cfso383775d50.0
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 20:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307359; x=1797912159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aMz8scuMc7S2q1BpE41kYsZnAQvGT1dMKDJ3Ed4729k=;
        b=jeyT4JeoXiT0ZwWVmNCIK3hNJLjnc3wWdXQl+p+6U0VJiDCvEWvTaR3JlZxwXdvSzz
         b2ig8LE1HeaNVhv2xVwT8AiZqiiIMcXRh+lq6uYEG7xMZYuGXF87eUIgVsXLAh+QK5xN
         4YLAXO0MQXhrQWCk92Eu2uL6GJDJKmL4aTc1mSmTnpT5deGboQU8fpOW+WtNLKQDTM6J
         HBec/VfQhY23T/dn9drXNWUke8R/ZUbuFmoztjNiKKSameffmLcAehwJKz98huddwlvg
         7Qj7r2e9SO5dnS8o6oIaAd3sSV59ACUnRkNpQBX8o7csslTuaMKh5ReGMpav6OLnOMIQ
         kebg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307359; x=1797912159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMz8scuMc7S2q1BpE41kYsZnAQvGT1dMKDJ3Ed4729k=;
        b=eAxHbap4HEmjsVL1NB6fc4apzW3GirZpIoqKOJitx5B6VT7iEGTP6dAJPy4LDc0anv
         l8ROHqlRapYaTYPiVrjWhxwPpdaGzemE0t781hcTzzsN/WvNW18FmdTX9sif35xnxphp
         S/yA1H9vMokow8lpaJL2uSqgJLkKADoDpRhdcRYdZWAXRppGBZXF4Hhrf0NWsU2X1rhX
         xQdDb9fyHYXnNu+doEer76UItej7AXOncbW9FRb+JY49/PJTlJ1Ve0Xt/QdV8B0vB9jT
         f2LTVw2RnjG51e1dyJe6B5Nib2Wb0ipzp5nIPdrVpCNBLzBmym2OANBVrE8YCR5zt4ij
         dSFA==
X-Gm-Message-State: AB4q+uFKpajb6GCNhrVg/9Kw8APqSKLkcJsJD37zVTgDHLOoyZN9pbSn
	RDbh7kXhS35VGU0c3W87VSPlKiNWVP5rhUZlorioVZkg/nJvyw6J395f
X-Gm-Gg: AZFdTZdMDaDAzkzQSUHkTXtW9NKkxho7rlPdA6TNysEeAq3Bcwhaom2of2LDuGsMsCv
	c7zDrekEx0rGvUPiwMuHJbwgZ5sosAF/mNLQ4qtwCF0v84NPyhCX5hmhOfjZLyGeXdowpW/kB4Y
	DISxt8Jkq3kh+yRgAGOGvmEKsQxSImvPB63SBPw9RpYOOjbb4VNndU7yci9h/V/Nm3CjvFg69XN
	8GDN296bDccyKA/SIFFmI96dHVpmgneChKEpYZvmLBv+oOAIrfkduFx5ixJi2IxXNgC1Mpy0f0o
	xNPTzb66FEYLKZOW+f4f50yYF5vilVIeAPOZujq/5hjxxUCabSUDeSufxXIPwvjCCHr4PREwr4e
	V1efF+WBl/t5ws4Uj5Pgzh0y2yAttZABKGbgnnL+03+lQ953DF7cFek2xhjuub2x46AWX+7eUQ7
	JgaO2v2refNLopCtP/Y0TaGolgpSlH2Z/DGXnzrrCNELFv4WmoDB9EzMBQjrxkU85b5LRtJaCX/
	Y/F/EdNjbRUZuAEzRBWx8Wli4S80SaERwFslIK+NhdPAlFA3hoZk2/cpgGPy8uSB+NugAdyHO1o
	tsxdkKYLv0rPhu4a6wDmvfVWuYDoXJTpp01eQzjuNX5zo0W6zligsEKmWM/2qZ8YMYzP1VIq42R
	afTlR0HYdTplG9sne49abWkBuBVeFaj9Z8D8Guk/35v0+Lb2QbLxSK4rrtW+dmeZMV8kQIEhAOB
	L96cOcOJNR6k7WYQeh4LDkiXdYQ9SAcI1F+CvR+hBp1V9JvZ16SedUdUWjhuaZk04DDpseWOXh5
	giMz9sx2ZwQ6iEKhA43cWBVYF7frMXaVfZPmQ==
X-Received: by 2002:a05:690c:86:b0:8b4:f6c0:c80a with SMTP id 00721157ae682-8b7775ffff7mr37507517b3.79.1797307358687;
        Mon, 14 Dec 2026 20:02:38 -0800 (PST)
Received: from tokyo ([2601:c2:b00:663::c746])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8482d70sm3361167b3.36.2026.12.14.20.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:02:37 -0800 (PST)
From: 0xAtharv <atharva.a.vartak@gmail.com>
To: perex@perex.cz,
	tiwai@suse.com
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: timer: re-evaluate read unit size after sleeping
Date: Mon, 14 Dec 2026 23:02:02 -0500
Message-ID: <20261215040202.165948-1-atharva.a.vartak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Atharva Vartak <atharva.a.vartak@gmail.com>

snd_timer_user_read() computes the record size from tu->tread once,
before taking any lock, and keeps using it after dropping ioctl_lock to
sleep.  A TREAD ioctl issued in that window switches the record format,
so the reader wakes up and copies a record larger than the size its
buffer was checked against, writing past the end of the user buffer.

Compute the unit under the locks and re-evaluate it every time they
are re-taken.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Atharva Vartak <atharva.a.vartak@gmail.com>
---
 sound/core/timer.c | 44 +++++++++++++++++++++++++++-----------------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/sound/core/timer.c b/sound/core/timer.c
index 50e31827d9ff..3357a020b81e 100644
--- a/sound/core/timer.c
+++ b/sound/core/timer.c
@@ -2434,6 +2434,21 @@ static int snd_timer_user_fasync(int fd, struct file * file, int on)
 	return snd_fasync_helper(fd, file, on, &tu->fasync);
 }
 
+static long snd_timer_user_read_unit(struct snd_timer_user *tu)
+{
+	switch (tu->tread) {
+	case TREAD_FORMAT_TIME64:
+		return sizeof(struct snd_timer_tread64);
+	case TREAD_FORMAT_TIME32:
+		return sizeof(struct snd_timer_tread32);
+	case TREAD_FORMAT_NONE:
+		return sizeof(struct snd_timer_read);
+	default:
+		WARN_ONCE(1, "Corrupt snd_timer_user\n");
+		return -ENOTSUPP;
+	}
+}
+
 static ssize_t snd_timer_user_read(struct file *file, char __user *buffer,
 				   size_t count, loff_t *offset)
 {
@@ -2445,25 +2460,19 @@ static ssize_t snd_timer_user_read(struct file *file, char __user *buffer,
 	int err = 0;
 
 	tu = file->private_data;
-	switch (tu->tread) {
-	case TREAD_FORMAT_TIME64:
-		unit = sizeof(struct snd_timer_tread64);
-		break;
-	case TREAD_FORMAT_TIME32:
-		unit = sizeof(struct snd_timer_tread32);
-		break;
-	case TREAD_FORMAT_NONE:
-		unit = sizeof(struct snd_timer_read);
-		break;
-	default:
-		WARN_ONCE(1, "Corrupt snd_timer_user\n");
-		return -ENOTSUPP;
-	}
-
 	mutex_lock(&tu->ioctl_lock);
 	spin_lock_irq(&tu->qlock);
-	while ((long)count - result >= unit) {
-		while (!tu->qused) {
+	for (;;) {
+		/* tu->tread can change whenever ioctl_lock is dropped below */
+		unit = snd_timer_user_read_unit(tu);
+		if (unit < 0) {
+			err = unit;
+			break;
+		}
+		if ((long)count - result < unit)
+			break;
+
+		if (!tu->qused) {
 			wait_queue_entry_t wait;
 
 			if ((file->f_flags & O_NONBLOCK) != 0 || result > 0) {
@@ -2491,6 +2500,7 @@ static ssize_t snd_timer_user_read(struct file *file, char __user *buffer,
 				err = -ERESTARTSYS;
 				goto _error;
 			}
+			continue;
 		}
 
 		qhead = tu->qhead++;

base-commit: c283b6cbdd9cc1c8e658d629297abf7a8a309273
-- 
2.56.1

