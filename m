Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351064;
	b=OQwjlIkRDlIPBLMqh3vRVVexIRE+HjAdPF+2HLQX8aM7ofoohEtTAKPQtJEWz+yTvVA2
	 VEoJz/64LJLBzSfVxthBLb1mr5x/YHv8b0NrQ/bxLGWCxVo6ThjItyz5qAxTGrYWL/RRW
	 zMuVYXqBREmypaU7lstnPVukCrAXSec5eXIWuSOSadGkirKFpDRqmLCki01k93nLZF+im
	 Zzd/K6Ah1L5mW07BqURhnhQVO5UoCKjqYiELhn4bzL9Ckkf367RT3hHTFYBU6iJvyMnV6
	 QzetFhq4I2kdhMcqHEUOzsCS48+c6wQVGEaRDw9nU68JYu/avNB3HF2TXYvXtoD4Xzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J6xIoW7YjxReQWkLL78Ng3LcP6kgTmTXrhPQzgbsp7U=;
	b=QwGWQ5r4jTQZYilXds+FYA87NNKHj/1yxIw+M5+uH23ry9/tl0/s7itWTUxW45a7SdB6
	 l6AjedY6OD/iJOWuP5TnRHqlF6G1GDz3USZTP5nxCTS/tnAxLIBy2G0mW7bR7afkkGe++
	 1ijnHUXzsHHKaJJYtx2qR6MmJFqG1XC0fi2jGdMNJqYnK48phunHJDy000FCqjcLDnhCe
	 /uWH6U98lX+PsmDUqI5n0FDJt2sp51qRZoybEzUzRpF3tqn0kJoHkWy+wY64id19Q4A9Y
	 w+ow6PKP2UP6+DAvJnh4Uc4AgHcQaDRG9PmoGW6KYUHtYOz3RIQm76JI37YGpUobrag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MaPR6dC5;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1078B606A32F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 16:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1078B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MaPR6dC5
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b546061d58so2106553c88.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351063; x=1797955863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J6xIoW7YjxReQWkLL78Ng3LcP6kgTmTXrhPQzgbsp7U=;
        b=MaPR6dC5UXYcHg9JWEhApaKqx3S18D38PeR/PiaaeTZLymegvnk43DFp6E8l+wQ3H3
         jI6Jx8RqacBB4pdEBGpQxlOnH+vJcGRGjTuU/A8gkTVkn3HlZ1ElH51aLWB3pE71q+i6
         nilDoifSGbL04yGOrz36S/ehWs+Ar9Qu13pUS+AbDUT2SIgLBLjvC6FhEVydsV3RHBTM
         XVo50wHbRPtYIgwo/lY5k1ws2lhAfI6l8Xgsy2IYMqtfYZnNZ+QL+YV38KyRjH5hgAWB
         nRiZqMApAiDcpaRYi4QmWpAuaYZdh4w+qXoN8JaCIw1QLo6FxtL7uID54XRSCultrx9K
         eMcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351063; x=1797955863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J6xIoW7YjxReQWkLL78Ng3LcP6kgTmTXrhPQzgbsp7U=;
        b=FLVeVWtyg3MEt9ycknU5sMIuXEcerVscec1Ic/XX1VJ2xf0MtG/0C43CYhhYE5V+eY
         u3fxaQpJo/I2PNNjYEHCDpFomN7s+JgJvQZX2FsvtyR2tU8lA6MuyTdJ2IbJygI52QGf
         2fUtq9aKV2IlpLHXiOxamlZJuX0qWKgFSB1x50yuwRF8GyWfFz+ZnuU7rxNzowF7doUh
         SkrBPkD5ayMlVnJhvFXj2rGS3MqKV9DzxbJwty5wu7jp7420BnXc3/Kt9YiXC6xrYFlh
         A3oUa9ddndIHLuOF30QmgAL2fjKep404HxPb41LXXernFpfLypbKetOy1jpHqpTN3940
         xPkQ==
X-Forwarded-Encrypted: i=1; AL+hErFCeZRaRUg0tP2go9VP1A+43tQAHOEaGkOaWLYXu87HFY1O2p0PO/tR8Zfa4+E6T7DKHaGygzjCWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGSJc+u/cMtedGWCrLKO6sZy957J7sTmf2Da0cy/qJaRPmD/kZs
	E6INdkInMU3cwvJgfHy57H9NlpUZJEB/6Wa40asbnT0V4IREwbyAVZJC
X-Gm-Gg: AZFdTZdgPMOf45UUFAw02lHCn6lPDnb9HYPC5KhwK/tg0gAVKB9g8X5LEvYrOSyrxkT
	PpXvVcXnWRcvG7DZGBZ113rvRes26Ky/D3tYs9Mq3rniojlvXZFJtTcOzcORs868MMgUk0lncN8
	FWh+Jnk+u3WcPWq1g4RcxYqtHce1pN91L3zM1vUF6eat/qYZAOAF7OXAhkPv2XeJyLGvcS8fCaN
	Na5D9rAH58PpLTGDSXeqg9jmB9kkWyQs+9ulCh2zxspEPpqjpmHZzGRQzkQ2RCb6T3kJKSC9kef
	hZpvDRsA6a0qWMa1NiOVoOqLFGeLIBf6ACc45qz2oCyK9n6hYS3u07bTUZrEweSCd30fQjjcom8
	J/uEzqeXflkCr650uEDJVof95FCSUR8cpA+hsB8sUiVuh5sYTerxo+3nuKuqmKEH+wMNEnXBjyB
	v2GF87EIkS+BTJA5bE9yy0+p9qmlGcN1O6klaGlSlNbS2upGQugtXX1JrpPukrNuAk/p3NuwIH+
	5kSnvNwzEOkud5TKCfoU/El9StBVOqIOqNCnmDBN+BQPpfgL8wQYNKAQrxH2HOp0Y1MD5DO4M0/
	ok85ubydpaZ3+JHq0U8Axe2LF7h9tyhE9M/h6KLQ4csG8sgw9JxMkI6GtGhJfD8szzHX3xNqns0
	=
X-Received: by 2002:a05:7300:2215:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-389fc803c93mr13903524eec.3.1797351063112;
        Tue, 15 Dec 2026 08:11:03 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:11:01 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 8/8] regulator: bq257xx: Add platform device ID table
Date: Tue, 15 Dec 2026 16:10:19 +0000
Message-ID: <20261215161023.2055073-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-9-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-9-jerrysteve1101@gmail.com>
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

Hi Jun,

bq257xx_regulator autoloads on the RK3588 laptop, with both
"southchip,sc8886" and "ti,bq25703a". The devicetree has no regulators
node, so only the load and the probe were tested.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
