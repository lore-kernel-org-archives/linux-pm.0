Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796950709;
	b=B+Ot2CqQBeFSIpnn7JaEXOfnNqNn/Wa3LwCYZ0Dj3FSLyIrYoZAV9ZnA78vFTb4Yq+AW
	 g3J7NlMNahnWa8iKPYwJ+F0UNGwocPgjJF4AwK5Ot7EDopWbC+peYlS/5U8OOlLO9qmZT
	 +iV9/Yx/EgQYycbHPyI3PMsjzXTFrw+3JKYutQsjSdZvmdWARHX4yp60YGCSbScN3oZa1
	 W8LfKCsbH7kKhqBoRkajc1NMi2CBpBBkGxQrT2CmnZgcQQo8baKotVNann6pIuBeI39ql
	 4dKPJTmEi1Bc1n9rHY+rNXm+Dr9DkXm1E0Qpfv5k5eEY23z1zDrIlhBV/5Q86JT+9Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=G1/4m/TsN6mwzWoYWEN1JVSCGS/fAAqAS4c7rcpnBQs=;
	b=qVn1OPd7MOKZ/Yt1MhaTAJnpgEQGMyMs4dSHfAMXAjrt1tqmyQvdoj6B4r/KaT7TDTL2
	 Hm5hGV+VLUsKVa98v6L075Uzpy1unMM/Fis1LwNdj9jUczcgGuNDqf//jS+42xuPk/Vg4
	 RAkhGnlMchjJIrOx6OdqlrA9SpVM4BQ/AHGzLhgghXXACGn+mSUskFKnmXz2KqRZwI/dI
	 Bv13Jlz7Q4f70c4Dfj/OC6YD3wN8OHHUik9irmvzuUy/VGXYEc5EoPtuzDzCa80CTenkW
	 ED51lNngIqiwXhj2P5LxEA0mTSRUfBc8pHGvkDi0jnGQq4OrheNbUbhAXqcZEacioeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0U3IO4B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32863606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 00:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32863606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0U3IO4B
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71c451c1efeso279664eaf.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:58:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796950708; cv=none;
        d=google.com; s=arc-20260327;
        b=GRoW02OheX+OtpxU74KU1VGas6iaBBsvR8540IUirqiT9LOvr9bU4eipTxsekLyTwj
         WNkXlTtdW5/Qwq695aTCp0JjRPFty+jhYx+qmqEnxi7nHxt76DOfZMZ3VYyxz9SACH+P
         cUDc5Fw6U8cvkfcKGNHvVN2+EEB+eKR6vwIy6qBydSiWS7O5P9czuGeDG+chCJJbm3du
         fIzkJfusfIE/Y4FbmOzmKPi7ksUsFY/9Gb5CMj891+xP5QHHU804C08lKg0Vml/rC/BA
         82TY8SMBPDcIy1Qr5Z7Ftch1yhAC0Cd4fEsoNidfJiqH0KbpWlzwOrxMemk9H07fa5QI
         o7xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=G1/4m/TsN6mwzWoYWEN1JVSCGS/fAAqAS4c7rcpnBQs=;
        fh=Jb+xSDjh+E5IKut9rFkaG4TW4Cgtu9Eu3kw6rkbo0m0=;
        b=S51RvSxR9uAdRNb9/tLWs/97AQiaHrBpWooL3gZJ0R1UEmUGP/09CmE2bEqHexlGSJ
         ivFCpoHeMW88FdLx4ziPokBQFVNj4jhR7SjC69zOgguZzWSPDR/Gp65LgbkbZRdh65fi
         YRviAYL+ye88n9x127f45Lbi3qpyot1D1mWK8pZktJoDAgau/GyZceuqhtFzw/8OOs5W
         Ze/tdeAgTcJD9vrtDqR3XV4bz6Ky+g/bOcif+gTB8+hNLHk8au8HLlfNfs0W4dW3Hv3j
         RmulL4d6XvKSdMLbMokjOT/i0M261ieeHbGm2a3cQEeVHTUaVwm2TrZ1D6WoSKQ8b1fM
         b1IA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950708; x=1797555508; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1/4m/TsN6mwzWoYWEN1JVSCGS/fAAqAS4c7rcpnBQs=;
        b=E0U3IO4B229r1JDwNwq1SW737v+yrDxWz2D0QwURxUYgsWUlPbuNTr+uutMwF7n3cr
         kBD0bp5ph5FY+Tf5UC9WamhdVO2CG6ROtOjibhhXd42R0gogZH9ajnBOyL4OBrtguwNu
         cfE7ayB9uxIN3SNVM97w2r2mzvyG7wBvT7bwVYNyombDE3uU7d9JBmc25lkOBYB8oFLj
         VaiXjXVHcaqS24u0jPYHL1Prjsk0KxhHHD867C04hJPcYPReEaCJts5g5B/fYOw9VR9h
         URGn4W0BGmOU6dFvgJEV68xZZxzU3JuoYiqHC9hLibF9IQPKpe6888UnjPIv75tVzdf1
         OJsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950708; x=1797555508;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G1/4m/TsN6mwzWoYWEN1JVSCGS/fAAqAS4c7rcpnBQs=;
        b=e9zrbBEfpva7/ZRMUWaGnxH5mls0Ovc6AyWAz97eD+hXBMxkkGT4xFAogDQ6oaNgBy
         kRXdgOoyR1Nm4qCI4d0C4cKr0TkSYVn7MB+82RHFHga4nDYTabZcP74Xml4i++oxoz+S
         j6tbMxq/OIcEwvl5Fdvd+g9B+F+GJDUfeGjzjXmg2W+RjZAKaCxJQW2hRUeLj7C/Xaym
         2oqdlbzHchBLq0jnov05M97DQUjtqH3nCJtEbQXnavhXo4/NbGqL25R8bKRkaMQnhFdF
         arjKBjXadvCfXqAoYSJYplAJ0AF7epY8APGFuTeGbMyOossrxiRUFNzBz1tunsmBt7AI
         DLjg==
X-Forwarded-Encrypted: i=1; AL+hErH3PsmH9T0jqHRnK9OQC4xaUSYTPM8M6a5wrhQSJNj4xj1KMbLxWqMAuFufJHQFqpweJsqjCUKbAg==@vger.kernel.org
X-Gm-Message-State: APuU4Z80OMJEOT7l3DooLN9cYRR1TUPMGxi8xfDaRFUvcDI56HWQRAdy
	e0Cx2bxTv5RZfB4Qv4yf9OOlaUbVamobL4n9hjSLGyvayT60HWTIcpM3rCyLFre3udKDQdC600O
	zGaO9sxKFH9ex1GAVHUMrOeIgzh8tOCA=
X-Gm-Gg: AZFdTZemR3FVu2zB8nubRUUlHvLEiQd1l1Tg3miEgOq4osnnTAS/2TnkEcJp4UiYGTr
	a++4/zAn6Zl4k3Y4uLbn+DOp2DND1po8mg2BSj5Vg2AlKlo/Tg+hds+Nn3F+2UcyihOjWXKKQ+E
	bXj+zn8tV60kBfB7We/evurICbNNf446V3TR+ge0yvts5vKBmVVT7H3JWhHfkqYdkKbXpzQCL0w
	eFpMztWyTuoLZPxyXlZ5KSwM/9tnrAgvfXYL1/Es6sU7fu9ELvsWADwlpaDcV4dp6JnrxDXqL9H
	n0rsV9K7HAs9+vE3e8VO4vNOdjsjx4RKMb5kex9drOEBjqwzHz/Cpk3VOIdFam3/ksqqZyLUm4i
	E+/HtMTbihEeKtTopJrEiMNidAygsUxFddhYlGTbA+F5ka1E29GMZZW1Pl5b/mJFtmrVX/fAiUa
	CeMZ7fnXe8K35QrUOKVILiyW+gO/wMyjR+k0cbUWBCVuzYDQqU6XCK+QSrHao7/0KHjvFtSA==
X-Received: by 2002:a05:6820:1c9a:b0:71b:7b70:6716 with SMTP id
 006d021491bc7-71c4cf8779cmr724274eaf.69.1796950708128; Thu, 10 Dec 2026
 16:58:28 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Santiago <farwayer@gmail.com>
Date: Fri, 11 Dec 2026 01:58:17 +0100
X-Gm-Features: Aa3M54oqJvKslW4wGHjo2x37m3MGRy8kNPfFlGKmdbP0LxmymGFT4YBXVH91LU8
Message-ID: <CAGR05a=P0OAJeM6C=eAmZRKyqE0SaaU2rx0JZF_Sz5RzE_RnEQ@mail.gmail.com>
Subject: thermal: qcom-spmi-temp-alarm: trip->priv overwrite keeps cooling
 maps from binding on GEN2 rev 2 and LITE zones
To: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, linux-pm@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Cooling maps on thermal zones of qcom-spmi-temp-alarm GEN2 rev 2 and
LITE peripherals do not bind to cooling devices that register after
the temp alarm probe.

Disclaimer: I am not a kernel developer and the problem was analyzed by
Claude Code, but it does look like this is exactly what happens.

The sequence is:

1. qpnp_tm_probe() calls devm_thermal_of_zone_register().
   thermal_of_populate_trip() sets trip->priv of each trip to the
   trip's device node.

2. While the zone registers, the thermal core tries to bind every
   cooling device registered so far. thermal_of_cm_lookup() matches
   the "trip" phandle of each cooling map against trip->priv:

        if (tr_np != trip->priv)
                continue;

   Cooling devices that already exist bind as expected.

3. qpnp_tm_probe() then calls qpnp_tm_init(). On GEN2 rev 2 and LITE
   peripherals, qpnp_tm_gen2_rev2_configure_trip_temps_cb() and
   qpnp_tm_lite_configure_trip_temps_cb() overwrite trip->priv with
   the stage index:

        trip->priv = THERMAL_INT_TO_TRIP_PRIV(chip->ntrips);

4. When a cooling device registers later, the thermal core runs the
   same lookup on the zone. trip->priv no longer points to the trip
   node, so no cooling map of the zone matches and the device is not
   bound. Nothing is logged.

Whether a cooling map binds thus depends on probe order.

The underlying problem is that trip->priv serves two different purposes
on these zones: thermal_of keeps the trip's device node in it for the
cooling map lookup, and the driver keeps its stage index in it for the
set_trip_temp callbacks.

I hit this on the ASUS Zenbook A16 (UX3607OA, Glymur) with
next-20261209:

1. PMH0104 I_E0 is one of the PMICs that supply the GPU (GX) rail.
   Under sustained GPU load it reaches its first alarm stage, so I
   bound the passive trip of pmh0104-i0-thermal to the GPU in a local
   DT change:

        &pmh0104_i0_thermal {
                trips {
                        pmh0104_i0_passive: trip0 {
                        };
                };

                cooling-maps {
                        map0 {
                                trip = <&pmh0104_i0_passive>;
                                cooling-device = <&gpu 3 3>;
                        };
                };
        };

2. The GPU cooling device registers after the temp alarm probe, so it
   is not bound to pmh0104-i0-thermal: the zone has no cdev entries.

3. Under load the alarm is raised and the GPU frequency does not drop.

4. Reloading the driver (modprobe -r qcom_spmi_temp_alarm; modprobe
   qcom_spmi_temp_alarm) works around it, since the GPU cooling device
   is already registered by then. The zone registers again, the GPU
   cooling device is bound to it (a cdev entry appears in the zone),
   and the GPU frequency drops whenever the alarm is raised.

Thanks,
farwayer
