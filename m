Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897337;
	b=BLDPOE/P74lpxSwgiTCbCskYP724Yt6EgYPGNU6ynP7nE8IRTwCZ8d6BNJaGU3N2Zga8
	 I760jrlgBvPvUEDFqx381dobeVDwgO5K8q1nu71fBMvnypyf8ZDNANAn3YwlBPB5jKphQ
	 X4GwPzgn0JUk1NS9J6h7O0WRp2aJGN/gEWOC/pYY7f1bTwSKb/62qtBbrB3x4ZAyYpDyS
	 KEjz/wuDzjiPkpCePmdPRkYDr3db54rBD2xnmpW+KUhAQW6qaVI6SLjyCT+nEhAWc3dYT
	 9eQbXgBE5iIQMiBMs/TxZVTP5kHznzPBZoPm+ErVUTcslr9ve3zOXIINZ6J0P2Ij0jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RfjgJPWK60uVCXX30VSf/3W9GgVyeXdUQ4TOIKoRJWI=;
	b=1X0mFkrRH306P7wWMXK//z98glauKUBncFHf8Z4JW11K+GnMp+BRwIohrx+dHT69gS6/
	 eulzARQf4iwnPb5/qjhAs0yQe+3ll/b28IkCirXXH5sbWpvryfeqAqlQM55rcNXt52mes
	 QwSDlKzvy947zYH2/nFZrWuZC4Le7b1Os8l2IRqG838UElUDLUT6LcFinwKWpPTHvXiCA
	 61Uj0CPYryBTJTBUmfXHXKcp+kavEQCCZzoi7rYDzy+nnW1tAhDMZAbZW81S/50G2LHgs
	 cpmRYXCbvxfZymBbeBLizdEM2DNGTzozVy8W4mZjiNP3OMMFXGsB8Q5iFIFffooUTCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lz71NqIn;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBC7606A684
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 13:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFBC7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lz71NqIn
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so877348eec.1
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 05:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798897336; x=1799502136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RfjgJPWK60uVCXX30VSf/3W9GgVyeXdUQ4TOIKoRJWI=;
        b=Lz71NqInAHg/VdYUaAYLaJqgSUnilC+xFhMtA1LbpOjwfasOd2iLuaVK0qM0FZ3PuU
         9VNQwB8NK540PxYvj+BmMGJYEJNUIm+x2NuaJNm4uJqiOJceWGb2TEBT5vY9jDDlSnWZ
         pzoB6Q2VQ7XKIGbqonjqfkp4ujBZNTJZS/FxiN/ZUyo4cCdxK6WKxzJNWSvhj3uMZJwa
         0KqD88ty7yQEsTFvQCnNQy8injuUnyTb1MYcANXhDYUmggL8bRlklcVOaFL4b4cQUy4z
         HTy5L8GbBjzcwzv1NfoEe/d2KVDzu7Lt3Gggxng+55icUyxi0SSa1jzPYmbC9tiZaYrb
         PYBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798897336; x=1799502136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RfjgJPWK60uVCXX30VSf/3W9GgVyeXdUQ4TOIKoRJWI=;
        b=Mn2dd0Wf+0PK17vtps2MMR7b6Qi3jXmIKJW7fA6ivjwvxJlOdOAXsGy2a/Ub1La3D2
         ijPaAe1DnBKQcXbSfCgHJmxawvJrjn4v2yYuAmfhrl6DOjnZgmGW6qrwOvNXAgZQmhRn
         YEpuzCya+K7+xIZnEcuh883KNyBQ80XYfmWAQMP5+WKwmttNMCM5v72ry3resohVLPxV
         MrnOCVVltdFACipwWXTX/9DXcEs9NZhWMpgiLeNUINT8MVoGHyifHY7DZHdjjMGp1pNY
         diZwbBHMbl3foFIAovtFQZ8v1ITnZBdD9wF0fiQvNjvWk/aSojpmGPQ1CtmzSakafsaM
         VEHg==
X-Forwarded-Encrypted: i=1; AL+hErEZJE1e5/TEqnDDljgvjA3pYuEoXpxZhM7QgsH0iAMj2rs0ekxCFgbA8gKm3WqcVtpBxc2QT3caEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPLW6jerjQzhd1wyrI9xmhv6X2nakDIn3PtMh4+WuYMIDTe8CK
	H+mxPcBP/0An4y4mAVnY8uxE9AQNFK8Qm2dUCpv882ohaLGr2+bj20FG
X-Gm-Gg: AZFdTZdDKSt2V4lmUQ1DXb4UWqb3JOh8jOf02e+fWbq78EAjWXFMNIjzk+KxViDIvz1
	kxgsUVGBd4nA94oA09BrZ0dNztlb22OskLKPWJ2pIjSo04k5UheAeGAcNBB4DOHE5Tzx6iY+wFj
	GcH5g3SyLmlWjsfaKuCofvlsjxP+VpwgO8K5knng8Y/Fn7pXabyZIRUGE1m+huIEWL4+MOzkoK8
	3xqnh6UJUDIotid2bXrWJWfiMOGTJwyfnDkHWNtxT3wqYpA22k4gyVWk2KDmn7uVTGiYgKYptm/
	C+WNAyyLbIPIVzr0fT1kQGTk5HNqt/2v5bDhYxoS20VEQwTwWOmmK8MbhtduQ+th3V7XIOWfbYp
	gfT2tXuZghFO//X+WlZcuhq5X+nPDPuZfizN+7zbUbmttY3+MGEQa43CY0OcoZgxk/jKspyWdQl
	51nReoqklOXxLrY/XJTcl0NEIYy0ZsOEN+59hIY7zya7KWTzRbIUTGL3T32g7uNPB3Oe8PprlN2
	o9+SrJdiYB2GCz2Xa4Myd9Tv3tqFeUbQ3PVbcM7Q9YQcJIR9hiGpXYRvDUX9HfcqS0Eu0sjYNkK
	WvL7hRaNfME9ONRLSLsJMmxG0BzcvhyajBPhkkLu5436QEB64mDWKzH4PP4IHeUn/cpSDbrbmku
	wNeeRf7V3LXaeWAOu
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr54386055eec.32.1798897335811;
        Sat, 02 Jan 2027 05:42:15 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm109715292eec.11.2027.01.02.05.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:42:15 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Andrew Davis <afd@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michael Auer <mick@yoxcu.de>,
	Prachoday Sutar <prachodaysutar7@gmail.com>,
	River Zhou <riverzhou2000@163.com>,
	=?UTF-8?q?Matev=C5=BE=20Stopar?= <matevz.stopar@axis.com>,
	David Heidelberg <david@ixit.cz>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: power: supply: bq27xxx: Add TI BQ27220
Date: Sat,  2 Jan 2027 19:12:01 +0530
Message-ID: <20270102134154.024e5ecbd98fda1e@lapis-mainline>
In-Reply-To: <20270102134154.841c551bf1a3dd4e@lapis-mainline>
References: <20270102134154.841c551bf1a3dd4e@lapis-mainline>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The BQ27220 is a single-cell fuel gauge with the CEDV algorithm. Its
status bits and its AveragePower() command differ from those of the gauges
listed here, so it gets a compatible of its own. It signals events on its
GPOUT pin, so the interrupts property applies to it.

Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 Documentation/devicetree/bindings/power/supply/bq27xxx.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml b/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
index be0f1f7292c8..984903a6fffd 100644
--- a/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
+++ b/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
@@ -21,6 +21,7 @@ properties:
     enum:
       - ti,bq27200
       - ti,bq27210
+      - ti,bq27220
       - ti,bq27500 # deprecated, use revision specific property below
       - ti,bq27510 # deprecated, use revision specific property below
       - ti,bq27520 # deprecated, use revision specific property below
-- 
2.98.0

