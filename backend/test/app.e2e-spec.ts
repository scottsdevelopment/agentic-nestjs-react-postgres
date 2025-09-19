import { Test, TestingModule } from '@nestjs/testing';
import { INestApplication } from '@nestjs/common';
import * as request from 'supertest';
import { AppModule } from '../src/app.module';

describe('AppController (e2e)', () => {
  let app: INestApplication;

  beforeEach(async () => {
    const moduleFixture: TestingModule = await Test.createTestingModule({
      imports: [AppModule],
    }).compile();

    app = moduleFixture.createNestApplication();
    await app.init();
  });

  afterEach(async () => {
    await app.close();
  });

  it('/ (GET)', () => {
    return request(app.getHttpServer())
      .get('/')
      .expect(200)
      .expect('Hello World!');
  });

  it('/users (GET)', () => {
    return request(app.getHttpServer())
      .get('/users')
      .expect(200)
      .expect([]);
  });

  it('/users (POST)', () => {
    const createUserDto = {
      name: 'Test User',
      email: 'test@example.com',
    };

    return request(app.getHttpServer())
      .post('/users')
      .send(createUserDto)
      .expect(201)
      .expect((res) => {
        expect(res.body).toHaveProperty('id');
        expect(res.body.name).toBe(createUserDto.name);
        expect(res.body.email).toBe(createUserDto.email);
      });
  });

  it('/users/:id (GET)', async () => {
    // First create a user
    const createUserDto = {
      name: 'Test User',
      email: 'test@example.com',
    };

    const createResponse = await request(app.getHttpServer())
      .post('/users')
      .send(createUserDto)
      .expect(201);

    const userId = createResponse.body.id;

    // Then get the user
    return request(app.getHttpServer())
      .get(`/users/${userId}`)
      .expect(200)
      .expect((res) => {
        expect(res.body.id).toBe(userId);
        expect(res.body.name).toBe(createUserDto.name);
        expect(res.body.email).toBe(createUserDto.email);
      });
  });

  it('/users/:id (PUT)', async () => {
    // First create a user
    const createUserDto = {
      name: 'Test User',
      email: 'test@example.com',
    };

    const createResponse = await request(app.getHttpServer())
      .post('/users')
      .send(createUserDto)
      .expect(201);

    const userId = createResponse.body.id;

    // Then update the user
    const updateUserDto = {
      name: 'Updated User',
    };

    return request(app.getHttpServer())
      .put(`/users/${userId}`)
      .send(updateUserDto)
      .expect(200)
      .expect((res) => {
        expect(res.body.id).toBe(userId);
        expect(res.body.name).toBe(updateUserDto.name);
        expect(res.body.email).toBe(createUserDto.email);
      });
  });

  it('/users/:id (DELETE)', async () => {
    // First create a user
    const createUserDto = {
      name: 'Test User',
      email: 'test@example.com',
    };

    const createResponse = await request(app.getHttpServer())
      .post('/users')
      .send(createUserDto)
      .expect(201);

    const userId = createResponse.body.id;

    // Then delete the user
    return request(app.getHttpServer())
      .delete(`/users/${userId}`)
      .expect(200);
  });
});
