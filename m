Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798591701;
	b=nA8Cm7z8ZQMhYsa4fA1rZna8cIxW++ttOthU6bYSZJKGgofDijUnmZtb5x5l24KtfdxW
	 QtPNzDUaF/jBhYq798d9nm6Woz3KZmBogWCHLN3vzGgVXwcVrPjjCgsAA2RjNIbCCp7iO
	 gpdB5KEWemUQOTqm0go2SkZ9S10PXb9QcUyVt9SAjctauUOMHT0SHWbVfYXYPV0LN2AJR
	 6mbj36oCigElISjmTjF8JEFzWCdUAhMwoLPPli5wg1voxrR+UqWUUGmNwsoK3CAj1XBiC
	 OLZshJSsknkdKPXbi+ZGRFOsfEGxgF68V+TwCm7XgRB/GNfxr17PdqMwfr21XeSZMeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591701;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=upIp+W8tI74YJ+5d8cit86ueGRwtnRBc6Ycv+T5LxuI=;
	b=sV1fjLEv+fy2bV4f8shF+7X1VMKW07QPGlenQ+/kELBKLxQDPO3MTL2RYizppRTwGoy3
	 8Y07FkVCht3rN+YIVZGaftyWuuXRTkbLcLim5kUZLt3CXbEy3m+oKnEpDztVrH84Xc2rr
	 F+Gm2nm9Tp+9bqdyp9cjzfW8n5bXcY9348SgX1cG/2ezUp0Hoffv++Y+igtiGiWJgCP0P
	 TAgpnymCCA4sSXHjtedIAL/BfM3S8ilGiHBkQmd5s1N2EoTjdKm7Zrnr5+dooLEDgm8aY
	 nnPperFIAhspEVaa40dufkTMHe4cVjLSwW+1GRUrQdqm9x66Rv4I2dYyIzbklh2vzYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVosVJCm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE567606A686;
	Wed, 30 Dec 2026 00:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVosVJCm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798591700;
	b=u5+md2elUFM08MyvOYaVQYMSYuPBT/lkDa7pjQfRnlUnk8bc95n65t03DMT70yXSs4dK
	 w5d6z4B+AYFp+4x055zf9UWYzhpTz2S5QSrJZ6FbNDnm3ObObaCNcNsywREi3BUIT/6G6
	 8QSM/v1aVPFHMOyPvpi5HGCoOSkMl4FUJT96TVC766UQXSRW+noVGleHQL1xyXnmc359m
	 fOKZalEqLZYlACQOvrHvZoLPKMLgvGNVD8r8VIl8Vz/NUjzTVoc2CPPKe8wHOtJQniKm/
	 q5uyEUdqvr4E8kAy40My6S65ThyIZWDBCc2+noTH+q9nY2qYtTIZ0gagUSS2GHJtIow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798591700;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=upIp+W8tI74YJ+5d8cit86ueGRwtnRBc6Ycv+T5LxuI=;
	b=sVVrexc/gy6MH8xuGL6nuTuWRb6Lb3b+oXVjMWNUnrmhISlP4KSnFXwlzmtY/YE4hmdR
	 6L3blL97PZNstOqQ4f38csHSKFHVWc3qRlpx2y1jQT6ig954l9pwuOA/o6axhpFV40/AM
	 9V1uIu6z+9gyhDDTi3OhFu+aEwyi53kw1Ud3ffMBfBkfRcl1c1zJIkMUSfgkP3F3gatQS
	 GBUxo2dhqSI3dUIp/0Ex3B97oljc5ls9pMArMbcj9UCUzrBHDCLlbL6uckVRk0inmxwbP
	 EWXvySVgZyKc460jAUu/yPnc09dmlVXxNk5fl/V/HpoAg+12K9kHtuIgdacO3AQLyww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 566F71F000DB;
	Wed, 30 Dec 2026 00:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591700;
	bh=upIp+W8tI74YJ+5d8cit86ueGRwtnRBc6Ycv+T5LxuI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OVosVJCmjxg1MzTRraVBClQf4mNPf5fj8tYnqM8EleKHQMACLy/SDiMiCpvQM4/LM
	 ivLrKcqVt+54Ike0L6a5B7vk0M38qcoOlvKZYYAHvc91jIg3wCsejtsiPmbKioBRQs
	 e5oiFdf9P563YmPOz73FZ9DFFa0AX2IXPQluvMWAAsVi8S5yXbB7/NtFZJiv2NfE+H
	 GZxJNj+FGSmRtmRSNuKiz6KpjYzCEF73ovvQiC8/JOnpkcmluxL4zmQQQqEPLlM3jr
	 DZowiblOBWNGJV+Ri5P8g1xnY49NlLGRRC2CarxXWGQkYGD2yfOXqlpfhUGb3uIvs9
	 tXktgnTfJiSRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D74F158940;
	Wed, 30 Dec 2026 00:48:19 +0000 (UTC)
From: Vitaly Babiy via B4 Relay <devnull+vbabiy86.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 19:48:21 -0500
Subject: [PATCH 2/3] ALSA: usb-audio: re-detect feedback format after an
 implausible first value
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-d90-feedback-v1-2-5733c06a71b6@gmail.com>
References: <20261229-d90-feedback-v1-0-5733c06a71b6@gmail.com>
In-Reply-To: <20261229-d90-feedback-v1-0-5733c06a71b6@gmail.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, Dimitri Wegner <d@zerovolt.org>, 
 linux-kernel@vger.kernel.org, Vitaly Babiy <vbabiy86@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798591699; l=1741;
 i=vbabiy86@gmail.com; s=d90; h=from:subject:message-id;
 bh=Zb33w9CZUEWcuDpISZnNAHHDeovdgqi7fzxP5JF7mjg=;
 b=ajhPIMg/6sJWcj9APMYgTWA+I2rT8r5LXhf68UDwFujYnkw8T+JM/oxpYEEQY8ttqDSsq3jFF
 PKfsJy15xjFAiLla2UXRlpEd/PaW4Vq9ND2YQUvbNfQcs9nGLQ5O1m7
X-Developer-Key: i=vbabiy86@gmail.com; a=ed25519;
 pk=C5vwS2dqUOSYoYcu+sm5CIMKNJCGxzm+SJ9z8Y/Ecno=
X-Endpoint-Received: by B4 Relay for vbabiy86@gmail.com/d90 with
 auth_id=2050
X-Original-From: Vitaly Babiy <vbabiy86@gmail.com>
Reply-To: vbabiy86@gmail.com
Content-Transfer-Encoding: 7bit

From: Vitaly Babiy <vbabiy86@gmail.com>

The feedback format (ep->freqshift) is guessed from the first feedback
value of a stream.  If that value is bogus, the guess is wrong.  On a
snap_fb_quirk device the wrong shift then sticks: every later, valid
value looks implausible once shifted and is snapped too, so the
"out of range, re-detect" path below is never reached and the stream
runs at the snapped rate until it is restarted.

When a quirked device's implausible value is the one the format was
just guessed from, reset freqshift so the next value is used instead.

Fixes: 0572664718e2 ("ALSA: usb-audio: Add feedback snap quirk for Mayflower ARC AMP")
Signed-off-by: Vitaly Babiy <vbabiy86@gmail.com>
---
 sound/usb/endpoint.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index 1f6b2cddd..5c444fd30 100644
--- a/sound/usb/endpoint.c
+++ b/sound/usb/endpoint.c
@@ -1770,6 +1770,7 @@ static void snd_usb_handle_sync_urb(struct snd_usb_endpoint *ep,
 				    const struct urb *urb)
 {
 	int shift;
+	bool detected = false;
 	unsigned int f;
 	unsigned long flags;
 
@@ -1906,6 +1907,7 @@ static void snd_usb_handle_sync_urb(struct snd_usb_endpoint *ep,
 			shift--;
 		}
 		ep->freqshift = shift;
+		detected = true;
 	} else if (ep->freqshift >= 0)
 		f <<= ep->freqshift;
 	else
@@ -1926,6 +1928,9 @@ static void snd_usb_handle_sync_urb(struct snd_usb_endpoint *ep,
 				     ep->ep_num, f >> 16, f & 0xffff,
 				     ep->freqn >> 16, ep->freqn & 0xffff);
 		f = ep->freqm;
+		/* the format was guessed from a bogus value: guess again */
+		if (detected)
+			ep->freqshift = INT_MIN;
 	}
 
 	if (likely(f >= ep->freqn - ep->freqn / 8 && f <= ep->freqmax)) {

-- 
2.98.0


