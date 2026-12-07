Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652506;
	b=mhY3eSexxvSaV124Cy2R5K6MGaMqL+mb6PvnezdG4SD4JkBHUMHRU3HbZVqw4BeAglEQ
	 Wa4oBguJj7eeBOOoUkrv4TIXxrnyJ5dyrwsoRW6yWyIwKT0v0umrYfxByVBJXreQy7sLo
	 Hx2HmevDcm34rHHNzH8IDiFIlza2cbvmi94UFL59nFTdeyXf9p0ga83/j/ghs8x/iGtK/
	 a05s7xDitiXnQ4MF1zTmWHyDsAASNeZSC+hroZhTRvCuqLJlUQBB/3OHKNPfRe0bwyw/r
	 XP7mi2J2uOIoMMD56equ+mulzeQauj10kt81QZWzGfn5e+vf8ipveGfnzF52Cajfl8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652506;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MkUuA9MAcItosNSmiMwHyWoQDi7VOTK8kWXXPWp5yDE=;
	b=hIAEr7YIV2UnRC4Nz2gio/QCJcknirtEP+xJws8A43Dc3TzoPEVv5gM3vLG1iLRunCJo
	 K6bajDyoSzH5/t6dPoI8rpAwpPwADnEsaDGTkQHprvQy6e4gdEwxof7ra9mmSvYgiWvFz
	 dvDYjclN6fZFn26Zda86mu2z0RtkuEeagFlg1YcwYJ25jlOSHvSWrg2DAq72cntOsv91V
	 kqvp5AZHbb2F/d/E69a/jYn+X6kgrB6F6Z44KVHESbe1Tfr/Fl5GiuGnbGJl4VVK35bPm
	 93miAlthydPgY0yF9Bty1sguIDPAoIn8yQMbZONagY7Mxy74a+tP20hFkequ7pOvEFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BpB3vuI+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1136606A31F;
	Mon,  7 Dec 2026 14:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BpB3vuI+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796652506;
	b=UtNbysQzoQ86wcg5HE6jbeajYHe7L6GB7MHiXUOaWo75siLHS8pRwksqqcxqLYZoMNDd
	 MLk82QuIysUTS3QPhUxrZnZnglaooIPME5hVvJ0eIKjgleCl/5eatGImNIoUxdoqyP2ox
	 uv3MgXJBBdZfeeNEolN/aoX0W18Vl8VBaLsdm+sSRVHDYGMDJTm/Yi0yVjmP8+x3/qxnI
	 AUFAXhjFsNBFYxVphB9NBH237gqLg7OglM45iGcglBX6EX/7Fom9untpc5t8ouufL5SbW
	 /wNKS7pT6v+JSccS6jD56pSh/U0Fvi4WszCaMukLwJMCAoxGDtX7TmTg/iTkFM+dqLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796652506;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=MkUuA9MAcItosNSmiMwHyWoQDi7VOTK8kWXXPWp5yDE=;
	b=Sp0kRPRbW7Fj2bhymlB680IGOlAeg7UKiKYdCNEN+Vtj7XGQvvsAknmkWlq8667WZ5Kj
	 QKjliIWuzkr6s1vNAaf5TQ/bczM9xorenUx6QuSTDLyWU5k+tGAgpsH5LvenLrfzBYF+1
	 +JgoNi9OwfMAhkYFPo2ai3uHiq3e//rj88SmR5RJ3nFjb1YWnXUEw5imYdfU9YU65vacd
	 laFgVr6/jmeSo1n3S012uggoRrA7KPt3W12wVPbEkyU4io519/SPwxmlq0slVlm6RCNaW
	 A5RjJUybHZX0aQAHfLN2AoPNpJozKqgIO0Oh5VczND5BHALSu8t8doFRudpAMUcJ19w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 09AFA1F00A07;
	Mon,  7 Dec 2026 14:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652506;
	bh=MkUuA9MAcItosNSmiMwHyWoQDi7VOTK8kWXXPWp5yDE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BpB3vuI+NiycAdxkqXHUGVOd4+fnUjEqC7n6DnOKu9ZlHiR96exgwSzE1u3RrB3Dn
	 xoVyL6VRYRKuT2ydmzMY/Qhldk4q8V0+HQjZVwlNLUN3g+KoIkcTgFV5lLH0vN7lNS
	 k3C2bzGydb0NHWgAfBH/8io2FrlqVkDaGbvqNcWkrl8jxsExhqWSvU8em+3kmCagd/
	 KSgOEs8gZ+nizdjKxWRSJXw4Y5TKrfOB238415CWNvvnLGfC8ETopstI+ujLyNfgZE
	 vAIptDLnuZ0pbJFMcERmpxSkBxqUoI+SsKgQVLbpcd/SBgFSAbqqkgbWNkjdKEjmqR
	 D9WQ6RUN2tlAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 92DF150D50;
	Mon,  7 Dec 2026 14:08:25 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 14:08:24 +0000
Subject: [PATCH] ALSA: usx2y: Kill submitted URBs when usb_stream_start()
 fails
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-usx2y-stream-start-v1-1-b1e1d8344ea6@gmail.com>
X-B4-Tracking: v=1; b=H4sIANe9FmsC/yXMywqDQAyF4VeRrB0YU2/4KuJi1LRG8EIyFkV89
 451dfgW5z9BSZgUqugEoS8rL3NAEkfQDW7+kOE+GNBinqAtzKY7Hka9kJvCOPEme6UFIdo+T0s
 Ix1Xozfs/WjePdWtH6vxdguv6AYBGB812AAAA
X-Change-ID: 20261207-usx2y-stream-start-5347e220d648
To: tiwai@suse.com, perex@perex.cz
Cc: linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796652504; l=2097;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=JMfJ0YYj2VmoAnGdBNlcKDhpOqTaAUbiXEOxE1tbi7U=;
 b=I+SAv2OfS0kR3CYQIJwFMvkYJugbM2wiBWzOGOCwcdHm3rhY5KkrN663m47Jqo7Dj0cSQPgV4
 vCw10TOfSsMCm2MNJA6YgOsj+qVO/J1HXx6qKrGTY5aNOZgEGsY8Z+x
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

usb_stream_start() can return an error after it has submitted URBs:
when a later submission fails, or when the stream does not become
ready before the timeout. On these paths the submitted URBs and their
startup completion handlers stay active.

us122l_start() cleans up a failed start with us122l_stop(), but
snd_us122l_resume() returns the error without stopping the stream, so
a failed resume can leave the submitted URBs queued.

Call usb_stream_stop() on both error paths to kill the submitted URBs
and go back to the stopped state, as the retry path in the same
function already does.

Found with a static analysis tool and checked by hand.

Fixes: 030a07e44129 ("ALSA: Add USB US122L driver")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on x86_64 (W=1, no new warnings). I don't have US-122L
hardware.
---
 sound/usb/usx2y/usb_stream.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/sound/usb/usx2y/usb_stream.c b/sound/usb/usx2y/usb_stream.c
index 15e01c77567c..19708f9482bb 100644
--- a/sound/usb/usx2y/usb_stream.c
+++ b/sound/usb/usx2y/usb_stream.c
@@ -708,14 +708,14 @@ int usb_stream_start(struct usb_stream_kernel *sk)
 			dev_err(&sk->dev->dev,
 				"%s: usb_submit_urb(sk->inurb[%i]) returned %i\n",
 				__func__, u, err);
-			return err;
+			goto stop;
 		}
 		err = usb_submit_urb(outurb, GFP_ATOMIC);
 		if (err < 0) {
 			dev_err(&sk->dev->dev,
 				"%s: usb_submit_urb(sk->outurb[%i]) returned %i\n",
 				__func__, u, err);
-			return err;
+			goto stop;
 		}
 
 		if (inurb->start_frame != outurb->start_frame) {
@@ -750,7 +750,14 @@ int usb_stream_start(struct usb_stream_kernel *sk)
 		}
 	}
 
-	return s->state == usb_stream_ready ? 0 : -EFAULT;
+	if (s->state == usb_stream_ready)
+		return 0;
+
+	err = -EFAULT;
+stop:
+	/* kill the URBs that were already submitted */
+	usb_stream_stop(sk);
+	return err;
 }
 
 




