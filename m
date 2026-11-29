Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920972;
	b=VlEfNKf7jTNyFC4rGNhdptpEUeyEXcJ7lC26vhynwNd4nI0M59KXJQIpH2zOdQzm6x1t
	 MMulKYbsIHgpngwbgek2k9F5NtGeAnTPfrKsobkkgZCscynPDLXcwRboz5gprdWfLcas6
	 jw5us6A18kD9gSnAKpPW248udWBlfQ2UpPECSr5fu8MTehaBGH0d/zzmCAJIUH25se84N
	 EriSsCeEUEGghxDZJiy+t5KJ3ic8TV16oVtLlFMYbrKHvD+THHw91thi8kgLh59ER1LUF
	 unvZlam3w0ow2/2LSy074nUqTBoFrQ2uVMRmkUVB2GuhSAbEK14rXbQ2ZvbepdjR9/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920972;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=hq8O2IBzt9GZvt7c3MMh1roiNHkaUD+SfYeBxOXqXMg=;
	b=03yg1+0iegvYZFznpTp1GVwaeA0DQOy5rvFI5K6wt1GFxr2eRUuO5nEV/dgMVInegLF6
	 zgbwZRmUs2qLptaiEWiPuwlSOFMQcDsSc0KARpKE4uhWr45O0GZ7RLq5aBtby68KbzY55
	 u/4UwlCcCFG7QSCkkbsok+s54M7n6ILy18RYNRkEBKWGyMsXLTUI+H5LLiDQ8GY38/Di/
	 OwGROKDfWwsGPqt0WEyC3O5mULVuG/VFx1vDYcqhCMx7jViOyMNUtmkg+bADeBQsMVGdU
	 pJcJdm9k80fUqdZUEdPfmaCjh6iY/40HDEOV6QzUWwPRUBd/gs9oprhOES9EuJYkRDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vincentlarkin.com;
	spf=pass smtp.mailfrom=vincentlarkin.com;
	dkim=pass header.d=vincentlarkin.com header.i=@vincentlarkin.com header.a=rsa-sha256 header.s=purelymail3 header.b=xWnfqywh;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=VLY1n9GF;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3C8606A326
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 02:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB3C8606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vincentlarkin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vincentlarkin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vincentlarkin.com header.i=@vincentlarkin.com header.a=rsa-sha256 header.s=purelymail3 header.b=xWnfqywh;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=VLY1n9GF
DKIM-Signature: a=rsa-sha256; b=xWnfqywhIxk4vbLUPlC7CFx5elkMmfwfhzBOTtlceNPZQYZATv4X+Ez5KyNsSrIZmtgFsff/+QYCYLuCZjP7blW2DGUOfNZKSzmBUeC/FQLVzrzpMGTc5h2FdQorHqc/4Vop1m1hc+DKy6NOlBNqHboFh1ylBi4pq1mDzYMFCmedUdFxeTeJ828xgST4y8sMCFyguQe066dSTnFWLhGCckLYy3ch6qkP+QvvGoZHA8wzH/21K4OMW30k9/isXQ9j9rjsHaBHnKIIrrvCzQlvD8VQcBGcfJe6E/zIjvk6+dVng4x2xsZQr8pgqFPCC9DkKpi2cSIaXO1q+QGzZ0N1Dg==; s=purelymail3; d=vincentlarkin.com; v=1; bh=NYlqXuYJXtMWi8x1fyCTfXazbpiabeSjIWjYyiDQUNQ=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=VLY1n9GF823Vx3co0Lwz8JGzM5Z5SJbjF0gb9rt+PSzEQDbIb75sZjaqyWzx8Aa6RR0l3QhgdLb4IaSd1iVQeTW8Co3OHWH/mnHU78z59ipRp3HaVWRG6TfdS2TKxTKJKIFMlb9hUfmZrAuM0Y3yChaFxr6QVcvvEVjkU2AHOGOUVUw6ByCagJ/rnBobWpPJzZbTBy456W3HhuBdWVvMcPQDN5vY0cKvaXJAAh7C3AP4ob0uU41zQaVorPnbaBZ2Pk1bvdFjfTM6cROWftWaLnEqKUhypSZb14pAfemydG7VzdEeMw/HYrgyVryiOticstc+9qSPJKKDtp3zB6zcZQ==; s=purelymail3; d=purelymail.com; v=1; bh=NYlqXuYJXtMWi8x1fyCTfXazbpiabeSjIWjYyiDQUNQ=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 378115:29859:null:purelymail
X-Pm-Original-To: linux-sound@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1075906601;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 29 Nov 2026 02:56:02 +0000 (UTC)
From: Vincent Larkin <vincent@vincentlarkin.com>
To: linux-sound@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-kernel@vger.kernel.org,
	Vincent Larkin <vincent@vincentlarkin.com>
Subject: [PATCH] ALSA: usb-audio: Add quirk flags for NexiGo HelloCam Lite webcam
Date: Sat, 28 Nov 2026 20:55:38 -0600
Message-ID: <20261129025538.1177602-1-vincent@vincentlarkin.com>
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
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

The NexiGo HelloCam Lite (USB ID 3443:e972) exposes its microphone as
a UAC1 capture device, but every captured sample is zero. The stream
runs at the expected rate and the mixer controls respond, yet the data
is pure digital silence at every supported sample rate and volume
setting, with or without video streaming.

Applying the same flags as the sibling NexiGo N930AF (1bcf:2283) and
N930W (3443:930d) entries fixes it. Tested on 7.3.4 via the
quirk_flags module parameter, each case after a physical replug:

  no flags                                         -> all-zero samples
  QUIRK_FLAG_GET_SAMPLE_RATE                       -> all-zero samples
  QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16 -> real audio

The resolution flag is the one that matters here: GET_SAMPLE_RATE
alone does not help, and unlike the N930W this device never logs
"cannot get freq". MIC_RES_16 alone was not tested; both flags are
kept to match the sibling entries. Re-enumerating the device in
software after changing the flags was not enough; a physical replug
was needed.

Cc: stable@vger.kernel.org
Signed-off-by: Vincent Larkin <vincent@vincentlarkin.com>
---
 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index bd00db8..c17ce0e 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2856,6 +2856,8 @@ static const struct usb_audio_quirk_flags_table quirk=
_flags_table[] =3D {
 =09=09   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
 =09DEVICE_FLG(0x3443, 0x930d, /* NexiGo N930W 60fps Webcam */
 =09=09   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16),
+=09DEVICE_FLG(0x3443, 0xe972, /* NexiGo HelloCam Lite */
+=09=09   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16),
 =09DEVICE_FLG(0x35d8, 0x011d, /* MOONDROP DAWN PRO2 */
 =09=09   QUIRK_FLAG_DSD_RAW),
 =09DEVICE_FLG(0x36f9, 0xc009, /* XIBERIA K03S */
--=20
2.56.1

