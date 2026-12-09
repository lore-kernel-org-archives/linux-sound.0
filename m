Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796790890;
	b=TLn4nJ7n9/FfELE3zqvi08hv1e4NMriV9oVexcoqP+OM9HNNHTLwifxjJq7eIiNqrlen
	 4M4QAftkoZ2c172w4LuHsTmlrFDXyB8GL/U6eS0lLYl6g3uln/KGprlGPk7xOb2eSvuym
	 F3EyNyy3Mv3gUQNWEo/xJNgGmO2sxLvVHep9jD9szf5FbwEcHUUri/C5QSbPV2uTNL2lU
	 tC7Gb3c7z8yzCBBI3343uv284AM4LsDwHFbRVrBr6+EHNjT1FhgRyZAEPsdFFYQqrE5t9
	 7zdjI/DRN5DWXIjElGxHK34pN68Nj76tYo2BCKMv4XewGKOgNbAZGsgwiqhL/rAqyDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790890;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=sF1/jSw1N2GXM8zK9NviDBM64e1dhDe64Gu5bkDrhDU=;
	b=q1f80SWTShhUY7490fTEh33CkZHNJHi1utj+jvka76toeV7Rc9F3mmP3Z8TyS9XV7QhB
	 fERHbmyGuUSDa3B9WhHO0Ko34A5oUXBA+PQtAd7/3CDrJ5gxk8zjkH84WogzEfBNxrIJC
	 FRUOD1cDjhVCa+uVrqrNuTOvw82g5I+dcVjcVw9EuE+/J1SgpwuTXwa6QMd3WCJXxnEJ1
	 4WIKHXaKj5CjJwOFKzV28G2S+BQgHxdatKWM/r0MxLU8TuXONzGyjpJqI2tlWU+2M8O5F
	 q7FAveTpvRap3HYWbxaO5xV1b6mTOf1PxAHCfU9ssjkoqjzs/wCSwVW3jYxe61TUafw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=1tBmsnL+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D9B606A320;
	Wed,  9 Dec 2026 04:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=1tBmsnL+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796790889;
	b=Yul7cbfl73M6kZczh1uPJBjnaxWx69/kpGiAlNFbUS1n2Rg3QMfh8bHGJJE9CG/ljaQd
	 gFsANJgmx0htAZKDsF4t6GwGo2Na6/NmALGPoeptrZeErfK8bGCaVKH3hoI8LqQGvGiFN
	 YKwdewQNmkSTeRG3Tu9pGMUHpjvvfxD6HnE33JwauLbCLHRz35ioTAOBTxfoMkBsgCUZU
	 R8+ym3t8Rc8LAJDrB9zUrjrIZ+nCiKtQ0AJXUVLeQMstZkeZwTwAmQ+ZXLnkLychfriDO
	 fkNa6tcOjkbsAsuArfsEpe8ncNJyD54H6FQXgNOqFs8fGptGA1LH/mdt3j+SH/W5p4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796790889;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=sF1/jSw1N2GXM8zK9NviDBM64e1dhDe64Gu5bkDrhDU=;
	b=wQ9ZVSAJJ/KQrd2N5VgezaD7Lcbje2UkQg0WZzdBFsM7Sw7vlgR4RPoUnbiY54rhxpki
	 AemMRcM2zMHhfSw5DEw8ybJJSC8rbILAjcTiZjR3kK8+457ki6+61zA7XwZprpP7PfO8c
	 LR8oRaQrMR6yrGb+0sAGcZM/1Z15K0bMRhHEEuNwd06Wbfq5J+9W/EuQVbL8j7/ySBs65
	 VqLgbZLvdvq7zR5ErHeRA9wijGEuag3DAbqAku46eBKje7zgzKAV1rkI0NNgWzr7Ns8WL
	 V2e2kjY7M8Q860108S686VUeVcb0WiXOBR0LMSKk0Rv27VwCt5aGCc7FRlBbDvbkeIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 17BA31F0092B;
	Wed,  9 Dec 2026 04:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796790889; bh=sF1/jSw1N2GXM8zK9NviDBM64e1dhDe64Gu5bkDrhDU=;
	h=From:Subject:Date:To:Cc;
	b=1tBmsnL+GIsFyX7ChGLb6tgcyx11XSh7YKsAruytYaYtK0KrOOcVvFGg/FGNMwL6v
	 JcPqmxPM6CEuOra6cOM7UfwyxXO61HPezoWmQBzWsZ7TjX3OB3L2pI9LjP0KtrpBXX
	 fIz2SmhTRdA+CcO7CrMQnQzztveb+jQQEluKk4zs=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8B02F516F8;
	Wed,  9 Dec 2026 04:34:48 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Subject: [PATCH RFC 0/3] ALSA: usb-audio: allow user-defined mixer volume
 ranges
Date: Wed, 09 Dec 2026 12:34:44 +0800
Message-Id: <20261209-sound-rfc-v1-0-da82e842da35@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3eL80rwU3aK0ZF1TIyOLtGQD4yRTEwMloPqCotS0zAqwWdFKQW7
 OSrEQweLSpKzU5BKQKUq1tQAtI8B9cgAAAA==
X-Change-ID: 20261209-sound-rfc-5228fc03b540
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, zhanjun@uniontech.com, kernel@uniontech.com, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796790887; l=2231;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=LHzlkVQAfueMac2cNwpWkkM8eGbZ/nd8EUye/EqfQbI=;
 b=K4fdCozjyLIYDtdOrz5SkF+AEOUtjs7g3Sj8ZWahI2A/cbGnyt7JQ/cLgbDxC4STMBWiATH2D
 diGKyvJaoyuDHDLaITB2LBprUBvOvXRxOMoHx/lL78qSPf2ZxGCmCnF
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

As discussed during the submission of the ECHO-A quirk [1], some USB
audio devices mute the output over part of their reported volume range.
A module parameter would allow affected users to test corrected ranges
without rebuilding the kernel or disabling hardware volume control
altogether.

This series proposes a mixer_range module parameter accepting a
comma-separated list of entries in the following format:

    VID:PID:IFACE:UNIT:min=VALUE

For example:

    snd_usb_audio.mixer_range=3302:12c5:0:16:min=-14464

Matching by USB ID, AudioControl interface and Feature Unit ID avoids
depending on the device probe order or the generated ALSA control names.
The first patch also exposes the mixer resolution in the usbmixer proc
file to help users determine the correct values.

Only the minimum value override is implemented for now, but the format
could also accommodate other range parameters, such as max and res,
if needed in the future.

Feedback on whether this parameter format is sufficiently generic and
readable would be appreciated.

The module parameter was tested on a TTGK Technology ECHO-A
(3302:12c5) running Linux 7.4-rc6. All ten test cases passed, covering
valid and invalid range overrides, non-matching entries, multiple
entries and malformed parameters. PCM playback was also verified.

Codex was used to assist with the implementation, documentation,
commit messages and offline tests.

[1] https://lore.kernel.org/all/20261208-sound-v1-1-07249d6ccc40@linux.dev/

Cc: zhanjun@uniontech.com
Cc: kernel@uniontech.com

Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
Cryolitia PukNgae (3):
      ALSA: usb-audio: report mixer resolution in procfs
      ALSA: usb-audio: allow overriding mixer volume minima
      ALSA: docs: document the mixer_range USB audio parameter

 Documentation/sound/alsa-configuration.rst |  29 +++++++
 sound/usb/mixer.c                          | 120 ++++++++++++++++++++++++++++-
 2 files changed, 146 insertions(+), 3 deletions(-)
---
base-commit: e5f6eae012fbc6139c1919eaa0451c12347597ee
change-id: 20261209-sound-rfc-5228fc03b540

Best regards,
--  
Cryolitia PukNgae <cryolitia.pukngae@linux.dev>


