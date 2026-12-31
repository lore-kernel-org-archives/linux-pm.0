Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698599;
	b=c9NrCtUr+Dph4rk2GuiQF4jLILZeAUXsIXTzU51WzLo3gTdthY8Us1b/N2J0hGkHhB1I
	 iFcBkys+yiDhegxvwfIDYkjd61uBzJeObKVBLn7NLorhLWICLEywfJ88nrur98SFyZ1le
	 y42GhXOkBCxppTav3R3DmzgDmtlWLgt2rFeHjMk9K6gW5LpMz35iH1AL3eNDwX1GhR+ZS
	 qNqcjCJ4nqYZlP6lQegJ4qvu+2X1L+kDxARVJnfC1dY9JXy1IL5jSVVh7mJWHqvYpR/40
	 ypVZ+abK9Z0yaXE/2s1f0KTWxBkDP1HYEnvJELrWJZe5vRE0KrDY+s8wIvJt4wTr5kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KjaHQfDQ/GSAJ71Y8NMq0zw76YVPvX+tIK4pRaE8ICw=;
	b=D0rAA3mFF8WaOaOo4qGnuprc1oGEC5U70iTLppwbwqIyIQowniGI8IaP/d9+RCtMpgOF
	 16dpex/h5RrEksrfFItzbeQlxey1fCdAt+uQUNeyHDG6OJ21VCoqL1uIDwu3N4urBKr4e
	 XsQ/ZA4HbnGoKkVz1+h1GNmiWbRAOZj9i1bn9A3Mf2AEfg146WFxpv++lM9sAbo1ntEQs
	 k1Y/oYTFqF0BiCLhYtytQZfRhS260kkYxQZi70E30lcDh4kohLAGRf55kKHblFQUUXoqb
	 Ok5quSBYI0rIPWDF3JV2LuIAm88yYK4rfTC6HVkeP/ng5AVjPNkcv/Ebc9k+lgLPBPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KV/ncTzu";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A43606A31F
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 06:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KV/ncTzu
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f47a86637fso39533315ad.1
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 22:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798698598; x=1799303398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjaHQfDQ/GSAJ71Y8NMq0zw76YVPvX+tIK4pRaE8ICw=;
        b=KV/ncTzug9PQVbALcHRC9iDXl5C33DxOl/nm/o/85OUDImVp0S9Bi/hYS0gFQuiQPk
         xcKajgS+yp3FWdheoacN2FPrCxEdVKoLFgBOrpyol9SzX6TOmKPra+gWOpKwAxjWYetB
         7EZ2O3x1cz/3K5T78AKcnaven6SWeJsXr/LjwL+vshEnw3oeH3Vjw3TSQ6eONsVSTIFD
         JWYXit/b8AnjCNz/BYVEMC7QsaVhmCgExhXh0hUTRnr6stZhvLF114OTJs7RtAhjD5jd
         mLDNenpPJkTXb1uW8caf4kSjyt0HHgGFbYZ/WmM5AAE0WqAfL0Ny+HM/ckO+2Xd5+egB
         fthQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698598; x=1799303398;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjaHQfDQ/GSAJ71Y8NMq0zw76YVPvX+tIK4pRaE8ICw=;
        b=GhpyC10pxiSR7ccuPZ7QoLNh33/ofc5eXvAC/IdBT0P6+Ba7WUK3UqWuB0EuRyPjDp
         ulrjQw3GcBrPVjS9hoyxw2j5dA+skLT5FqNkueeaKd+ibw4qu3s43RuRXyb/4y9LBfvH
         ajg+fd8XVxIcjVHq8NfBANJATR5JhZMeTYHZ4Z0P+lxzZ6gpillGUVBO4i/9ymHHRohz
         yQ08aQfiwQGlq54C4TOqlkl0UfsSns5aLihYJdOfN/UmYBGI63x4zuoipuVwE3yPORCz
         kQLm6Gcq1NI/aV5AbrNicF/4zJszlnTV0Q0beO7YuPsE94ww75uR9aMH4K5EvYe8dugO
         aUsg==
X-Forwarded-Encrypted: i=1; AL+hErGHWzJO/dZ6gfqY3AcdApy5uedB1/9oIW8wxfFwVhOoiKbmQcW1f/K9j1UpPm3u9BmLs3CTJgrBPg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFhvpKcyiEIH2djLgFW47MZqTxgBJSNpiHErzSRvGrlj/PmPoPF
	eDQUL25TqAaKG0NcN76qQ8EpfHr/gRLCnvw0DA2cNRhp7GEEo7zTSu21
X-Gm-Gg: AZFdTZdvPic0dI0JwPZXWZ2DPQSfA6leU9eAVWWDDLi4IJXeEyEN5BODythWVNaN4Yn
	iPwT7KToOXmqSDBx0yJbWLflzqVlVanEP52z4Gg5fbfnDFJQIgOmQuepJajWJ5J0jkytJMMexDh
	fmgS4d1aCIAlLLb/l0KpH6eCZiPj0LFqj2F8UMIVx3IbwaKRknRDdasfVtpSVMc1XqQ+vB18irI
	LpSOnrSLydU6fyhSt5c2jE/FT4pxqUDBop8Fu+BnUEuAcd/YVHI5U88hED2VYzYn78v/vEs2+pI
	EJra/tIaNG/e+Fiocv+nuJiLR/1NS4IG1yV9VirCjssOWIDjrZvvr+E5Fiq+QsJAmdaetvIa/qE
	To5lmPjTdUfctachHDTLJaCQlLdrqyhg+TMN8mYGh1rBqpMcRn3VG5fkzmjzi6MzyDvznbnlfcg
	RR4VEHFUo8+pXxeww5dk3sgF9LcUl/IZrQj1Zkj9BJsjZT9HPZwaQqfq9pgp239x0GKTPVjSL1O
	1sFTLI1GxjRf0MaBEmyk4tI6HiPqgI96JZrkvQFe7Os6zUiJP/x8BaOQLV88VFu2i4P1FpsrZ0y
	ip9PJozjy3oJaGJf1Fmv5lzbVbTW3Hjc9TBQFArxTodFZxw/mM1wGJbYt0MHqyZWz4dGyfqVL5G
	XhO1ZCOqI7hdhBe1C3cMLxVHu+rqPJ8Mxfg2ryMqkvztzXWEspGKBvcDgqqFAReHc+qQTh//6tt
	wi15ZYM4Hucb0QcshDhZ3o+g==
X-Received: by 2002:a17:903:b0e:b0:2f7:349f:a746 with SMTP id d9443c01a7336-2f7722fd226mr262456595ad.16.1798698598349;
        Wed, 30 Dec 2026 22:29:58 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm243924195ad.2.2026.12.30.22.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:29:58 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: sre@kernel.org
Cc: wens@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] power: supply: Fix AXP717 voltage and battery temperature limits
Date: Thu, 31 Dec 2026 15:29:48 +0900
Message-ID: <20261231062950.815-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

These two independent fixes address power supply properties whose
reported values do not match the underlying settings.

Patch 1 corrects how the AXP717 driver reads and writes the power-off
voltage selector. Patch 2 converts temperature limits from degrees to
tenths of a degree when the core exposes battery info as properties.
They can be applied separately.

I tested both fixes with local KUnit tests in QEMU on x86_64 and i386.
The AXP717 tests used an in-memory regmap. A software node matching
the Chagall operating range reproduced the temp_max error through
the sysfs formatter. Both drivers were also cross-compiled for the
relevant ARM or ARM64 configurations. I have no hardware results.

Coevon helped trace the property paths and flagged the AXP717 field
handling. Codex assisted with the fixes, tests and descriptions.

Carson White (2):
  power: supply: axp20x_battery: Position the AXP717 power-off field
  power: supply: core: Report battery temperature limits in tenths of a degree

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
