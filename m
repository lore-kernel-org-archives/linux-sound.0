Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709009;
	b=kiNQds7NvhPy8O17UfGtaHeTzHG0FXfQjZ1nFGG7Ui9+zpZ7STJK6W1rZw0HpmhAfbuT
	 soARYROYlMWW+6E6CN3lEkEfpICKRzMmMASX6xj0T22g2Y5dBpPLidkzhwMBK7UClLx3q
	 Ze6vlUklanZTiL0MX5CJJYwGbrb9XV1ZzNIfZhsoYkF5fp9K6kzs4DZqY5clITLAN8nHa
	 yVwBbZcMXQOmlLFkVABS0act/7+SAd9eyBb09G2mAMJI9TL4oWOG1/a+MaqPh/Cq6j4z+
	 Xx7l7X698UsLfN2s7zSlwJXPcFOmqYXMpdW1hbzwFHVmZ/KhMWJLDNcyXLrKApwIxGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cH61F7US3v+QKbzSEmJsFEUuxerXZ1SEYC2UAXATu+I=;
	b=Cp5QMVBWKQEnjNBvf5diP5SeLU/bRmNvoklCQ79DhDaUiu/yL/6DnpK2nMDSinWcNEoj
	 +UcdIVgNoxU2y3ywI3cZKzNJx/SlWwImvK1U5N9tHqvAtJ9kDwrNzUiKh1xG7bPNiLMmZ
	 FkU8xicrgZpQcEEDTChAfNJGUYHD7FzkLhUAGwhVcegW1FlODVDEDmc3oXgOqxH1am185
	 fsQC7EM5hgWM6O06Zt7yVLiKS7sqw+/W1+db3b1C+pwEg6kMxcLqEW0pzC6U55MD2sjcO
	 e7zE3v2WlIKTCye4VS7BXRPv1tNrqclh6tFi9cxJ2rmYS1g2YjdH6SIsyt6l/scft3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YiwEEOIb;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BDD606A32F
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 19:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BDD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YiwEEOIb
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1dcf62bcbso72882a12.3
        for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 11:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797709009; x=1798313809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cH61F7US3v+QKbzSEmJsFEUuxerXZ1SEYC2UAXATu+I=;
        b=YiwEEOIb6VeVzS5E3e4uKhX6h4RXAIv9fklzS0sKeIooGCEDw9h09FdGsBkNnkMYDq
         DMIIV/vq0Y8FLA4hlKaxZ3DUipxWraUHQP69CPHESNifEa0Zjz5TQ4Ehr/bfcaHfevxX
         u1Ee52/IOiYI++zhAvwA4qhmrGTdzL9VyGEcGo9umqurGKPpOOCVKENSrJcGOLx5y3d/
         GpzGWKtvCYZXmARttCN5XDtOI7ENEDgyg4eQINzjOT0SX/LLcndK5UP9UmN2NGJ2yZsI
         WQx/0/k5QJ3CoqcGsGA2V+mGzvo2/soDFV2jDg3GbJwYjQcuQtOPvuanYBAXaIkfbdoD
         Kv7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709009; x=1798313809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cH61F7US3v+QKbzSEmJsFEUuxerXZ1SEYC2UAXATu+I=;
        b=g16EycLKLh+mG3rrbBBfaLvyPD9x4lXMCXl83jajBrRyBOTSd87I6DQU9tG6y+UPtk
         IetJdbrt91gXvL802BJ5J0TxnwaMwXV6avb/9bzPkTIBiM/x8uFHDA7RnQXgDvd7pCaH
         gm9O9DB4hfc/61N/UQpQCmTlGpVE71sHkmHfm6CEHmwUvuCrDacgfA3Xl/7edjz93vEE
         TVmlgPUOHu5jmC7GDkmdGe35uM8IjJuq73/BD+xBjfZiTKCqsI4Fqbzmc1yDszy6Ey5V
         tQ2+tBQ/zlzUX61UYIErQQj8O1xFM847faDxkMO9cHeY/CMSieU87yW58DE/OYhaj5S7
         Yqog==
X-Forwarded-Encrypted: i=1; AL+hErHZSendekZjlOBqCW8SA3w5bo1wHnzdmmqF1jpyRQTLpINK+7Rl7EtVnqt/+z5XVV1wWhJMNuZk0xzCjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH6NHWtpig9g9rmu0zKvtB6rfDpwWY/mF8nsDYbItY1JlDY1c5Q
	xouBJUYdcTb1EkyFkCMBt11qrmGxDzUZR0UnBXZqaqg7B3HnJU8Nm6jO
X-Gm-Gg: AZFdTZfJJmuc7V7sscgjYuunstcnIcXmeoBoxgIWa4zaDGRbKzHEw67VNTCaDAusy0m
	AFJCVtFaFW8f0gwfws6XDfJgGG9E7LGSXIk6o6nMWsz9qCl73XvXK95bLRFH3RsKhNcaB7QS5YW
	TQ+mfS0tRX6kL+Gh99c1VSeLCZpFyfRoLRt01riDawBFO7FCIlPOjASBEMrguZ7sbPvOrtjmaUT
	DyFpLofuHuKxVbSuYZB+BGaok43wm5A08J5uUiXnwQoV39iL/nv/D63+hI94aBhN5sAZkXQRrM0
	8we/g28DfvyE85hPuD4PmI/NWA88j2FEk+SZ1diSREXdGtH7rGiTXpIVhDzVAybuM4J48fHEFpO
	4UV2iAl0aX2PAOFmdVgMoQht1I3dGolFR9GMU4yChjWeKlSupJvKEA6ZlSN6xCDXJt6J4eOCYdi
	VHJ1uJc0TSK080Q6nXPD92A1Z+UbNlZ07x4/3omgfeOhk9kKgQGN7RxFshI94nHmMiX4oAEUwpA
	8F+m+dUFaNIlaoz0elPNwnjipYZ0vnF2LIY3He6C6d5P6OorLDJQetdOakMPu69ffkWgsOCosVL
	155zP/vGoI3k0I9bH9qa3rTltw9oekt2biO8nrrKYRW0CMnsvQ==
X-Received: by 2002:a05:6a21:3a96:b0:42d:1168:a3f1 with SMTP id adf61e73a8af0-42d1168ab60mr2596520637.1.1797709008795;
        Sat, 19 Dec 2026 11:36:48 -0800 (PST)
Received: from pohao-GE62-6QD ([211.76.56.141])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143aa9sm1964274a12.13.2026.12.19.11.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:36:48 -0800 (PST)
From: Phineas Su <pohaotw@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	Phineas Su <pohaotw@gmail.com>
Subject: [PATCH 2/2] ALSA: hda: Check azx_send_cmd() result when probing codecs
Date: Sun, 20 Dec 2026 03:36:31 +0800
Message-ID: <20261219193631.15948-3-pohaotw@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219193631.15948-1-pohaotw@gmail.com>
References: <20261219193631.15948-1-pohaotw@gmail.com>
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

probe_codec() ignores the return value of azx_send_cmd(). If the command
is not queued, e.g. because snd_hdac_bus_send_cmd_corb() reads
CORBWP == 0xffff from an inaccessible controller and returns -EIO,
bus->rirb.cmds[addr] is not incremented. azx_get_response() then finds
no pending command, returns 0 immediately and hands back the stale
bus->rirb.res[addr] (0 on a fresh bus) as the codec's vendor ID. The
empty slot is reported as a present codec, and snd_hda_codec_new()
later fails on it with "no AFG or MFG node found".

Only wait for a response if the command was actually sent, like
snd_hdac_bus_exec_verb_unlocked() does.

This problem was found, and the change drafted, with the help of an AI
coding assistant (Google Antigravity) while auditing the boot log of the
affected machine.

Signed-off-by: Phineas Su <pohaotw@gmail.com>
---

Notes:
    No Fixes: tag: the return value has been ignored at least since
    v2.6.32 (sound/pci/hda/hda_intel.c), so there is no single commit
    to point at.
    
    Testing: Built and boot-tested as part of this 2-patch series on MSI
    GE62 6QD (sound/for-next b68ca538670e, 7.4.0-rc3-test-d3cold+). Note
    that Patch 1 stops 0000:01:00.1 before codec probing; probe_codec()
    with this change was exercised on the onboard Intel PCH controller
    (0000:00:1f.3), where Realtek ALC898 (codec#0) and Intel Skylake HDMI
    (codec#2) probed and played stereo audio without regression.

 sound/hda/common/controller.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/sound/hda/common/controller.c b/sound/hda/common/controller.c
index 18dae022b..2a59f78da 100644
--- a/sound/hda/common/controller.c
+++ b/sound/hda/common/controller.c
@@ -1126,8 +1126,9 @@ static int probe_codec(struct azx *chip, int addr)
 
 	scoped_guard(mutex, &bus->cmd_mutex) {
 		chip->probing = 1;
-		azx_send_cmd(bus, cmd);
-		err = azx_get_response(bus, addr, &res);
+		err = azx_send_cmd(bus, cmd);
+		if (!err)
+			err = azx_get_response(bus, addr, &res);
 		chip->probing = 0;
 	}
 	if (err < 0 || res == -1)
-- 
2.53.0

