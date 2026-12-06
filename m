Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525330;
	b=k8ldY9HxBlp805JzXw4woMPK0AbqporT4wLIhY6lELMKllLRMNdijVsVByVxbbYJvayM
	 i/F+mZB5Dll/Dylp9eW4M8etSUDRmeG5279jKzAw/iWAChuXStcPRaoPzSH+m6XcNx4JO
	 PwnWBwEQ7T7kUoyPd/u1Etx0GGHjLUvuinOmR4Vjd4KbbvkRtU+Z8UtkkTH6pFTbRf7A/
	 KBv/TGBRcoSQNglyTT6Ku1vMAE0TECXnBgxdD0H6m/wu8wefnzLcRnKeAiscsU0/QptOE
	 uyKbrF4nF5PCoDYEMzHTwYk4E4l7CuUDanj7llKslRH7vzsH/TMFEd1c4Y6MGm0KrRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=80sfQGYEuA6OWvae2SJWhWA1R4UdRWta8Nu10YcL8N0=;
	b=jGPFQERQxNpOJ4OuTQfoCqhbujqTWEhOjgBf1iJd1yBMq9077KNZmNKt2TonLO2ixaMj
	 xJQAne9dkXFQcd/QFhZDVkQJCPfuo3j7LAkJ4uAIBxouZszVJHKM/nBJyTdV52Com2hhs
	 vwJOokuT9PY2DfnApuojEsvrJaScgzGq8veZC+o5HlKVmeEXSl65xnW4kqN3j5czEU/pb
	 /01JZWO41lMqLFW6tsK4dpdhZJhAHs2nVvPxA2xW1BxIrkIz2c1cifkPcmC+x+K066u8B
	 nIFAgx3e9FhSG62l21jg65F5HczjeWUmebxyDCvrCEBe8Ngl/7qEpmLRNOW6fTTPscQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeLNluKG;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7A7606A32F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 02:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7A7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeLNluKG
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cded697ba49so937139a12.1
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 18:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525329; x=1797130129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80sfQGYEuA6OWvae2SJWhWA1R4UdRWta8Nu10YcL8N0=;
        b=zeLNluKGSSfkMToijwVeOT2bH8y7qIm/POpoZPAnfxhEfrZJQ1PPm0cVhhcJq4BCW+
         vjC+o/MF5sWvIqG3vKwf4WxlswRyXIHMylBkVeATTphanXmO9ORdP8ahBAY9+lG6KKNA
         ALKqylDYFwEkk7fPHnd1+HYukMkYRPjXItA+vRNHkOw90KNcG8oeVR+UtyLPa6NIhKH7
         gSKlFUkhONZvnx7p81+4hUaBCvuhduDYacU9UCV5coQXzL5fH8NoX3f6rc9r6eUnBoT2
         yAl1NSWDhF8nuWaAtJx7/4pTFoGxMSoNQRVusi9YIZVJcLaZtDmLgJjRAc8WUgmza0jP
         oWBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525329; x=1797130129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=80sfQGYEuA6OWvae2SJWhWA1R4UdRWta8Nu10YcL8N0=;
        b=m2SA0ajtFFmkXp1NU7GO1YRxav6RkUk0hGUwYmSJmXqXCewLTQRiZh/fSfhT2W71L6
         4EqkJCwtb4JRdPGQ/akQMc29m/YR4H4FMQzQFLHbzKc9B3tSanU6TcibZ0nhhKygXZbG
         2l/W6LLCgqnTawmAz+grhVZokeMN2NFr6mL+v9slugoJiHniSI9tFO8xkJ+v4Mq3eMr0
         CvgE9nSytfjKSUkPw2uaDSyajleYop4h9Rz9vql5xf2B0UJhOluHkqPySgOtXOKhpes5
         G/fGbKJrE3cocg09TZtktrqWeoXfnSjbstP2rUGERI/39p4lYjpiTBSsYwRhySeIW38L
         kGsg==
X-Forwarded-Encrypted: i=1; AL+hErEotmmv/96E88yp2eNf2xnRr1waW2K+g8KvgUH8E80iHmU4uEfm5KICHz/tCs7MmOJyXI9eizrrnE2hNg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9mniQhKCakUK/BmkVIRRAv1aNdOEKla9jbqRCKFoNC2Hx9EfXa
	WQXvzVaY5Y97X3tr6kntlT1aYhHMoax8+cMENnl43ephVCeTSSe42PJx
X-Gm-Gg: AZFdTZdCLW4R5rkbkPdhT16324+IVTgKMxw6e6KYyHOiWW75BQBlAHsqvg1FfMQFWc2
	GdM/6dMyu/31cjIMJDCIgAgQIdr8aVLw7lcQA1Bn5mQHuU4z/jFH65Hq9UEfD0yLua0U9+JfHej
	sbA0i1GXP5KjyxFpEyxoGN+oYznQeABxa8jsCutQ4cxF1PtSpf64eojbbRSw98StOiHMcrj9WFY
	WjOamo9eV5E1aU5cU8ZCm/DeqsrJIm5kGvyXELVFR/fWxpOYyp+wz4IIoTfcmnkvfyo5OKaZkkX
	EHEu8OMfKADgf1h64zFBq98rVX3IrFro6PtGpXUGLMYIn0IvnDQ+Ejeg3mbbdGsck9i3xc94L3u
	r2gPacfGlefCgV8h2eyICjdzGllr0Z4+lsUEyYigAe1gTXxklzr82pT7o1SLFocPOfpm4q5KLrL
	9Ac0JgdAD/DY9sJtgKXf6J27pQ2qwm/w5spRT2OflBWgiCAogf+iIKIn7amVEUB5v46SmwXgLHc
	xXP0zFdtqo1k4DSLB8zURCtlqlf+7uZQO43uUeI7jjrwMd4HWrP+ilZo3yG0icS1AxZYDLYJoY6
	yi6nezDOotWT/JrNo7CnTI7ej/2xEW7eNEPR1cSbEj4K4yYVJ19Vfl8YcgIur3eJ31Ft7RXQmTU
	pAw==
X-Received: by 2002:a05:6a20:431b:b0:3eb:4b16:1afb with SMTP id adf61e73a8af0-4156241af35mr6976789637.56.1796525329430;
        Sat, 05 Dec 2026 18:48:49 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce14ac081c7sm37523a12.29.2026.12.05.18.48.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:48:47 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rafael@kernel.org,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] component: release match data on add failure
Date: Sun,  6 Dec 2026 10:48:32 +0800
Message-ID: <20261206024833.37825-2-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-1-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com>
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

component_match_add_release() transfers ownership of compare_data to the
component core so the release callback can drop it when the match list is
destroyed.

If __component_match_add() fails to allocate the match list or grow its
match array, no entry is recorded and the release callback is never run.
Later add calls after matchptr already holds an ERR_PTR have the same
problem, because callers batch matches through void helpers and have no
return value to act on.

The stored ERR_PTR can also be passed to component_master_add_with_match(),
which dereferences match->num before returning an error.

Release the compare data on add failure and make
component_master_add_with_match() return the stored error when it receives
an ERR_PTR match list.

Fixes: ce657b1cddf1 ("component: add support for releasing match data")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 drivers/base/component.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/base/component.c b/drivers/base/component.c
index 655d68deb5..6b84ce9581 100644
--- a/drivers/base/component.c
+++ b/drivers/base/component.c
@@ -356,6 +356,14 @@ static void devm_component_match_release(struct device *parent, void *res)
 	kfree(match->compare);
 }
 
+static void component_match_release(struct device *parent,
+				    void (*release)(struct device *, void *),
+				    void *compare_data)
+{
+	if (release)
+		release(parent, compare_data);
+}
+
 static int component_match_realloc(struct component_match *match, size_t num)
 {
 	struct component_match_array *new;
@@ -387,13 +395,16 @@ static void __component_match_add(struct device *parent,
 {
 	struct component_match *match = *matchptr;
 
-	if (IS_ERR(match))
+	if (IS_ERR(match)) {
+		component_match_release(parent, release, compare_data);
 		return;
+	}
 
 	if (!match) {
 		match = devres_alloc(devm_component_match_release,
 				     sizeof(*match), GFP_KERNEL);
 		if (!match) {
+			component_match_release(parent, release, compare_data);
 			*matchptr = ERR_PTR(-ENOMEM);
 			return;
 		}
@@ -409,6 +420,7 @@ static void __component_match_add(struct device *parent,
 
 		ret = component_match_realloc(match, new_size);
 		if (ret) {
+			component_match_release(parent, release, compare_data);
 			*matchptr = ERR_PTR(ret);
 			return;
 		}
@@ -516,6 +528,9 @@ int component_master_add_with_match(struct device *parent,
 	struct aggregate_device *adev;
 	int ret;
 
+	if (IS_ERR(match))
+		return PTR_ERR(match);
+
 	/* Reallocate the match array for its true size */
 	ret = component_match_realloc(match, match->num);
 	if (ret)
-- 
2.54.0 (Apple Git-157)

