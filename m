Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796540231;
	b=VPiCGN7BeI6bG5pVDus5oaqYhNP/Y8b7bi7Qhx8UTEBmjREvaxjHFUYaJU96sqsEuCDD
	 hNxo9XjU9r5ZvJZ9XCQZApiYirDvX3RHj/LZAfnM8CRU5fdViKzwcAksBX6gHL/S3K/P3
	 dDoYJUXhIHdzUvsWNRgaKoWXOUv0WvRqu0yQDiGDvVnQBEdVDkJj03he00MLhVSLH8n2c
	 vBIG4SQMlQXU6HA6HxWushDy2kVMYGnUdSTt382OklBliM5tOBtIZ76AstLq+qOR27JR+
	 ab/W60WfZFh+N7r9EVwsN0CZetj/+3h2m+0PYThHTwDHdBS068KbKZcGowsNGcyay5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796540231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ij1yePU8IrBU0T6U8LfN3HZdOKUsu2mG5hUoWymuQ4o=;
	b=DYBb9980/Izwp8yjEgG2gtBSbPqQ6annR4PgWIHKTDd2WCeZyiNpD8LsUl/lLH0ixBuK
	 0j4Fg8tex/FJp+Oov3lgXLOhcXWPosy0l/rTuA5ZncPgy8e476hC7Fbmh4MiljA11/GGO
	 B6xXsmgtBNH8CCFwlWggZXu1zN1DvXQZwSmdcXeYeezo2Anbqssl61lB+sfE7cDghq4IS
	 vylv3xqK2PoQCBT9kP+BcweOxUpYDps4pTybPDW88ZeWeFewpUYE19zuSNDjn70wRJGbV
	 FveT9ctbuXOkxvNhhw2OZU2CrT7+2yEsynusNT4RcxxNSLlmIpNnX/9BBoceyIWrWlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5AVZdml;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3620D606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 06:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3620D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5AVZdml
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so3765241eec.0
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 22:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796540230; x=1797145030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ij1yePU8IrBU0T6U8LfN3HZdOKUsu2mG5hUoWymuQ4o=;
        b=G5AVZdmlvO6NCKXBcnq0StUswJvdM60puNBAhRJ8pW9JDdQbqku4SHoAgqMN2ytVSD
         gceJ9x9tOtcHxw7lGmhIIPqNv7Ixq9Aq/KxXiv82u3mPJLCTwCkgZuSclWBn2qo+K4KJ
         FebArFTXmeBkrIz3zBYzFHZGGfS2Nf68RBnADkl9uJR568ZyqF2o8Qpt2Xum9FHVyXv3
         x9Hs8uwBfP7IPcNNWLpVcCiWCcc5qJNlfwgjYFwleMp7DKX1Ptt0/FJ8ifVY3XxMWEHO
         jmEpl7lqXeizboP6XlDSCDSaJXs5Lap+syqJFeZekQdX32HNAodZ7bgiD22mQqhTzxk+
         QPgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796540230; x=1797145030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ij1yePU8IrBU0T6U8LfN3HZdOKUsu2mG5hUoWymuQ4o=;
        b=SlZxWEV967Zr1IHiwqzpSJ14DYjnqNjsC4JSGuQTO+tP7YAR5VEWbirG7GsWxwfEoh
         /hWIF6Y+ZDGbQBGePURxZbIXUhE2uM/Zi2OlO1vc0xKGUqXIoeRnH6XM0smQ39NpZBUI
         gr1CMc1w0G1jQc5Hpf70c/8zA+X4xxD0cvuIHFROtA7yVDmtGTvAWiZ6MNnxQtz3DkXB
         ggFzDUF1F7tsSC75214eFddTqINrALyC+ANgjcdni1EAMRsX8rBFLUJWEp7vXy73Lv51
         0jQUDUPoPvehhXCktgRuFPa9b7Jvq1oaksX2kHW+c5iG5QhHIwwvCKD0mKpZVPtGZuPx
         /ibg==
X-Gm-Message-State: AB4q+uEA57L7s5e7OM7istAlLLB/iv7tdCaJHbJro7dJSsjZwd39epMb
	16eHWO0RFvagDnKQmFBly3+qUzp3Z4ZZ5yQC4L4inUlCuP2Mwlj/Ur/+
X-Gm-Gg: AZFdTZfwgwtD+P60Uyv9KSstr41nFdXci7Ax118+rBW1fExgfqKhlh49OFrpVE374c2
	XIZKYK9rVhUxX+OEaZffHGVnlK8uHod6RJikD8R8gbqGbrtqlSXcXI+MnwDklWGwSqQVPs4HKrf
	/Qsf54/YJENJOxmcf/yv0O1vLcdpvsBoK5zYkWCr73UZPopRDiFnng9rn+vfva1G9c3s9s/gUN3
	Sd9DsLZ/Y8FZMLi/LPqIj+aLBerIGijb4OUoL2czQGIrgyA8bzsHxDqMOmiv3Nk1ZFdrNJBLQ2+
	tNbeMgZJps5mO9lp8RTHZVyoLGHHacCguUVrmypv/5wYeIU1BCeOllOQohr9RjGTuHfnBJAcxNY
	RcGd4O9XE8PNOZKt7biDeWUg0MgS1pUZgXd/SF6HUzmH82fH1Gm77oJjXFHzGfRfar0kgKIQbXA
	DT2qeZ+3kM4bl8R3K5N9WD8jr4+KxWZFCNmmGZztTJHCTxB6g9Gxgwrn5Jw0gFkd9H1SB1pG40F
	Av+/R5S1CN4EVib1SIphpZ9mCN9zCVNpPU8yKSrLYVwxmPDNCcFwhHj7dCNPufwPK/uf7Lj0hnW
	3U9DZX1pKZfpb7MvZfpkZC7n7bMwar1+sqBlURvGMJ8BH7RB5sZ8Mw==
X-Received: by 2002:a05:693c:69cd:b0:384:7b4c:8564 with SMTP id 5a478bee46e88-3875222a38emr5689244eec.41.1796540230274;
        Sat, 05 Dec 2026 22:57:10 -0800 (PST)
Received: from ico.. (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm24573790eec.17.2026.12.05.22.57.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:57:09 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	Daisuke Yamane <yamane07ynct@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] ALSA: usb-audio: Don't read past the packet with pkt_offset_adj
Date: Sun,  6 Dec 2026 15:56:51 +0900
Message-ID: <20261206065652.51981-2-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206065652.51981-1-yamane07ynct@gmail.com>
References: <20261206065652.51981-1-yamane07ynct@gmail.com>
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

retire_capture_urb() starts the copy pkt_offset_adj bytes into each
packet but derives the number of frames from the full actual_length,
so the copy ends pkt_offset_adj bytes after the received data. The
packets of a URB lie back to back in transfer_buffer, so for the last
packet of a URB that fills its slot, memcpy() reads past the end of
the buffer. A device can send such a packet regardless of the layout
that its quirk expects.

Subtract pkt_offset_adj from the byte count, as is already done for
stream_offset_adj. A packet shorter than the offset gives no frames.

For a packet of the offset followed by whole frames, the frame count
is unchanged when a frame is larger than the offset; otherwise
offset / frame size frames (rounded down) past the received data were
copied, which this drops.

This was found by the Sashiko AI review of a patch that adds a second
user of pkt_offset_adj; the change and this description were prepared
with the help of an AI coding assistant.

Fixes: 1539d4f82ad5 ("ALSA: usb: Add quirk for 192KHz recording on E-Mu devices")
Cc: stable@vger.kernel.org
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
Tested only on the Yamaha ZG02 together with patch 2/2 (see there);
not tested on E-Mu hardware.

 sound/usb/pcm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/pcm.c b/sound/usb/pcm.c
index 57a2649..d88ef29 100644
--- a/sound/usb/pcm.c
+++ b/sound/usb/pcm.c
@@ -1343,6 +1343,8 @@ static void retire_capture_urb(struct snd_usb_substream *subs,
 					     i, bytes, urb->iso_frame_desc[i].length);
 			continue;
 		}
+		/* the bytes skipped by pkt_offset_adj are not frames */
+		bytes -= min(subs->pkt_offset_adj, bytes);
 		if (subs->stream_offset_adj > 0) {
 			unsigned int adj = min(subs->stream_offset_adj, bytes);
 			cp += adj;
-- 
2.43.0

