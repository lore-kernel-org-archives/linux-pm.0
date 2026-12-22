Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915158;
	b=IiRFhZ/XQ989Xmlmg8jLrVFnwKfyJHqzua5Sta5s6QzryNniQnHGIjs/Ym1sejlTon0F
	 kLCAukXdubNZoDQ1vPV6pu1rpfFlcJ2ZCZsfkk5MyW4S8UAChhUXlQUlk80k1YgFUfByw
	 TYxAf199YDi35HJRl2vAlPesg2mLqUs2faTLRZuHhkad5QHNn3KN8rI1l/cWX9SMvJE2Z
	 A0Ix8dwJ11Vs9kWsh65LhLmyeFBOkibgPepE/ESgN21tlFZCNjKNhtkp/eoPwF8dHOe4/
	 i5ngKBDXkNKXI2vztFENoMgxBiP2UwDJZlOtajWUJxd+iZVELBvLasn1/z3usvzL1NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
	b=fJVbROIEoHDgk+gaxu4F1JDQrntlC1GC8MvrIARvbU9o1R6zv+1QG+DDUzbx/WZSCJjE
	 VLuGZamB9bzSPL4P2PZeemZGNsT4igLAc2OkpMcsZpBdNK1kVxUcb2AlHViCdqerFck5l
	 h1JD5mdwJCE1t+LhKYL0OdhE8YyaNfv7rdkDAwUAv5WDCx6JTY3pWCGgSWCklfl0M5HFW
	 sRc0mFWwJ4Gs2lX6eL8dgZspfl26GTa6EF220gdgAxiuHxCOJKcXjO2WWh2Ua9trWFzNx
	 gweUI4froUQzdx0lcSvkJXOm0aKr4wHIHwivriRc6sgtvvAP1k1yjb0/onv9DJRYUwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKlCR5y2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF1D606A336
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 04:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF1D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKlCR5y2
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso491475a12.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 20:52:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915157; cv=none;
        d=google.com; s=arc-20260327;
        b=CPdSgAebhzHLOUSg1YrPJg1Fi+p+9qtwtqG1oHH8p3rNEZgCQEnZAOQmxhd6h1AA7y
         9k0ft2+JNPGChLRlR9fxLWDjlXhb2ngYYtlIMXMpLCRl3FQIMhJhA59q6EKr6p0zOzko
         yLAC/SCKmiYYNz3jEqwRSxVOHs/RRyCdb3IpZCsUzjazUI5e5XnuXC7wr/ZwjsAO4Lhm
         u0EVLXtkjYwi56O6iGkRYGC5bTlckkPMpXqH25gHSDv6cxBpRuYcqmwQZfxTGwAL3U9/
         e2Mj1FtdTbdC4eKZBRCWqLpYRm3+eLoYjFsln6BTO+aTHrC99tRe3u1S+egnfVz+gd+K
         M1yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
        fh=lVn44twPq9nIZJcsQeXXXuSWv8oYlZBqXgicpTWOmJ4=;
        b=PQ1ysXS319AyeMHSiX5EUJRpsZYN1iYbleDuo3vLirMENsli1zbMoXktrHakWU8zpI
         i/4Z9n+i4qM3bLM52e+EksZM2z5sNpjASx9GX3srESu5QbFCU08ZnkgB2kfPKJu1ETV5
         uwT88JPZVswmZroRzesQ5pO9EGCH2wdj34AT3jOtc2JMnrLHPN1flAAgIfYuxsJ4danf
         JrN9fOsn0r5uK33J1ykHj5hMklkC1YmFrR2CrJjMVkU7hGbDqN7sB+IOaoTjRyyp7AqD
         lT1F9zuj+82i7QUdjIcivENkRJCztG5ay2sKtF0o4K72lCORZuyHdm0i0a/ch+XnEaLI
         2B+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915157; x=1798519957; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
        b=XKlCR5y2QVgBNkk2Sf0FhjY7TQiE4YyL+W/1GQoQr+CgETljixo2wtJZ4oYaunIVZm
         eMl9pEyO8I+cvwAQXKKJY7TJoQQH8Kh0LbLSwncPlYTIw68I/cmzSKcIadndVbwsBrXv
         DeA+1UggATIZ3uKTmn76sLFRmk8mwreNCnFEve7kq315E6pmHxQ/ArLBdL0sLtCw5vfT
         qCDHfgTnNgRGdGp0k5IPia2CL/Cc9RzEoAH5wrori4ZctTjYzbaQ1VKsTO1yG3SMMv3N
         +tojlhHqMQKYRQOR9hKjNMmVk8OZFyC5MiYfPrLMeUiOnF+izpnM5oMxD7bnQGjsJCAQ
         fBYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915157; x=1798519957;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
        b=sLgN7j+6kOwsvT3MSywXkf4bB0swvC7SlaC2EiX4Ba6dHicXjZwh21oQK6iB5GJ6jN
         OlRMrRgNodt3hgj+w5Mi/s5blf4vCaOo18/jtPjUNLlzvNOABNSYv2Y4DCzPAVqDOoUg
         QrDA6K8LsTjkst4erWm/1065dubgRC3Z+T42qy/aTxv5ZMdE78z/3b4Cu7bXjpWx/KMc
         YwoXEx2Bfl79AznNILrcRTHL3r+ujpcf6f4WGQYxmKqG/uCvXvcmqBzgR1+/ZTz79uxS
         HamMGvd6nb39rFfdH2YyJTucps2xcguTwvarci1A7LfIYJiz3KtFbhnOrSwhcWLbQa2o
         0aSg==
X-Forwarded-Encrypted: i=1; AL+hErGTxriOoIoyAr+hlemWyKjMS1of54yAv9V3pczJESbQxPgyilbuXV/tFhbvGVcULSqD75gdiEKb2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHMUzSmZJjBk6NsXAn5MO/xbcUgiM9d4Qmu2KWR1IcfyCCPctU2
	PBxgOxs1BekWCVoYjy1SmYyIXjyOhQjixU5FXdntRsNNX5Kzfh/I47OMQRc8A9+F3htaThVbPP2
	j1YLWFh8hYHLMdRwFLb6Qs98J0UbH99Y=
X-Gm-Gg: AZFdTZeOV+c3jXT69YlqgW0A692VSJDkiQYvImtf6hujj1ikQoSqwifJgj+WI/573Tw
	plZ6P/jEv1Z/6rnyqL1gy7Hk8S3BkXqMkBosrpC2vKt4vQoagQWFK3cPdeCQqtN8NsaM0SQ2sXx
	gW76+GOkcGP13QZ8Di9Dc6dJELEogUFQFxBdWcBvbxzUL3eYYmlnIOZ8uY7yzszYyGqXI8rrfOd
	hWEqdTo6xbONtwjbUiSipFd3g04QMR2aeGmbNkj7P+cc8RE/45AC81Je3/JFJWUY1581sQg5Bic
	7Y3QXCcjsLpI/Th1aJ7e1n7RdYggtg/pgHxUoET4ofHZNopKy755MgSuTGSVl0/uLm+IyTOcTu1
	e0I9mBWgGRx9aPV0oOeYUCAdHDSwRBW6FrdSWT397TzeF2Wa85gT+2ZzUHt8KO34kkOUmTSWV8t
	lEhUJ/8TvlQ8HYRjMdJs88I1qN/KLUXahcbqUMpzeta5CDtef3aer7EMbK1oj6bvivAaQvySfaX
	beXdTrBeMBWX/bXrNyDIXdB/D5rrsIjsP7kfnrEe7CV7PK3ACQ+CDS5XK23uSwbf10gFk5GQmxs
	fGdG9w==
X-Received: by 2002:a05:6402:2b88:b0:6bc:ab23:9489 with SMTP id
 4fb4d7f45d1cf-6d2ff4efab6mr434804a12.15.1797915156723; Mon, 21 Dec 2026
 20:52:36 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 20:52:36 -0800
From: Coldboot48 <fpestudios48@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
References: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
Date: Mon, 21 Dec 2026 20:52:36 -0800
X-Gm-Features: Aa3M54puqFGQt2ZwIEFkIbQDdF73UnDZgk3iwjxur2lJxXyTUnWEnc1E5SVhTKA
Message-ID: <CAKtGcbmRC-HKXRbcCF8PnZAbXy8i-RhB6=UZPsFAK1thTeGK6w@mail.gmail.com>
Subject: [PATCH 1/2] dt-bindings: soc: qcom: pmic-glink: document OPLUS OTG quirk
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Document the OPLUS-specific boolean property used by the charger
firmware to require vendor USB properties 17 and 24 before OTG host
mode works. Only boards that set this property are affected.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 .../devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml       | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 16ad4f5..60187a0 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -65,6 +65,12 @@ properties:
       The array should contain a gpio entry for each PMIC Glink
connector, in reg order.
       It is defined that GPIO active level means "CC2" or
Reversed/Flipped orientation.

+  qcom,oplus-otg-properties:
+    type: boolean
+    description:
+      OnePlus/OPLUS boards need the AP to set vendor USB properties 17 and 24
+      through the charger firmware before OTG host mode (VBUS output) works.
+
   nvmem-cells:
     minItems: 3
     maxItems: 3
-- 
2.56.1
